#include "dataflow_analysis/plugin_dataflow.h"

#include "dataflow_analysis/common/grouping.h"
#include "dataflow_analysis/utils/gui_layout_locker.h"
#include "dataflow_analysis/utils/timing_utils.h"
#include "hal_core/plugin_system/plugin_manager.h"
#include "hal_core/utilities/log.h"

#include "hal_core/netlist/gate.h"
#include "dataflow_analysis/layout/LayoutData.h"

#include <chrono>
#include <thread>
#include <fstream>
#include <iostream>

namespace hal
{
    extern std::unique_ptr<BasePluginInterface> create_plugin_instance()
    {
        return std::make_unique<DataflowPlugin>();
    }

    std::string DataflowPlugin::get_name() const
    {
        return std::string("dataflow");
    }

    std::string DataflowPlugin::get_version() const
    {
        return std::string("0.3");
    }

    std::string DataflowPlugin::get_description() const
    {
        return "Dataflow analysis tool DANA to recover word-level structures such as registers from gate-level netlists.";
    }

    std::set<std::string> DataflowPlugin::get_dependencies() const
    {
        return {};
    }

    DataflowPlugin::DataflowPlugin()
    {
        m_extensions.push_back(new CliExtensionDataflow());
        m_extensions.push_back(new GuiExtensionDataflow());
    }

    ProgramOptions CliExtensionDataflow::get_cli_options() const
    {
        ProgramOptions description;

        description.add("--dataflow", "execute the dataflow plugin");

        description.add("--path", "specify output path", {""});

        description.add("--sizes", "(optional) specify sizes to be prioritized", {""});

        description.add("--bad_group_size", "(optional) specify the bad group size", {""});

        description.add("--layout-dir", "specify the path of the layout coordinate data", {""});

        return description;
    }

    bool CliExtensionDataflow::handle_cli_call(Netlist* nl, ProgramArguments& args)
    {
        UNUSED(args);

        dataflow::Configuration config(nl);
        config.with_control_pin_types({PinType::clock, PinType::enable, PinType::reset, PinType::set});
        config.with_gate_types({GateTypeProperty::ff});

        std::string path;

        if (args.is_option_set("--path"))
        {
            if (args.get_parameter("--path").back() == '/')
                path = args.get_parameter("--path");
            else
                path = args.get_parameter("--path") + "/";
        }
        else
        {
            log_error("dataflow", "path parameter not set");
        }

        if (args.is_option_set("--sizes"))
        {
            std::istringstream f(args.get_parameter("--sizes"));
            std::string s;
            while (std::getline(f, s, ','))
            {
                config.expected_sizes.push_back(std::stoi(s));
            }
        }

        if (args.is_option_set("--bad_group_size"))
        {
            std::istringstream f(args.get_parameter("--bad_group_size"));
            std::string s;
            while (std::getline(f, s, ','))
            {
                config.min_group_size = std::stoi(s);
            }
        }

        // Read from given directory of the netlist coordinate data csv files
        if (args.is_option_set("--layout-dir"))
        {
            // Build path from expected filename format
            const auto netlistStem = nl->get_input_filename().stem().string();
            const auto csvPath = (netlistStem.compare(netlistStem.size() - 4, 4, "_v21") == 0) ? std::filesystem::path(args.get_parameter("--layout-dir")) / (netlistStem + ".def_dff_coords.csv") :
                std::filesystem::path(args.get_parameter("--layout-dir")) / (netlistStem + "_v21.def_dff_coords.csv") ;
            config.csvPath = csvPath;
            config.enableLayoutAnalysis = true;
        }

        auto grouping_res = dataflow::analyze(config);
        if (grouping_res.is_error())
        {
            log_error("dataflow", "dataflow analysis failed:\n{}", grouping_res.get_error().get());
            return false;
        }

        if (!path.empty())
        {
            auto grouping = grouping_res.get();

            if (const auto res = grouping.write_dot(path); res.is_error())
            {
                log_error("dataflow", "could not write .dot file:\n{}", res.get_error().get());
            }
            if (const auto res = grouping.write_txt(path); res.is_error())
            {
                log_error("dataflow", "could not write .txt file:\n{}", res.get_error().get());
            }


            // // Temporary test output to check if the layout coordinate distances are being computed correctly 
            // auto netlist_abstr = grouping.getNetlistAbstraction();
            // log_info("dataflow", "Distances between FFs within the same group:");

            // // Loop through all FFs in all groups and check one by one the distances between them (not a full pairwise, O(N^2) comparison)
            // // Also store the first FF from each group and check the distances between them
            // std::vector<Gate*> firstFFs;
            // for (const auto& [groupId, gateSet] : grouping.get_groups()) {
            //     std::vector<Gate*> gates(gateSet.begin(), gateSet.end());

            //     for (std::size_t i = 0; i + 1 < gates.size(); i++) {
            //         Gate* g1 = gates[i];
            //         Gate* g2 = gates[i + 1];

            //         if (i == 0) {
            //             firstFFs.push_back(g1);
            //         }

            //         u64 pairKey = dataflow::getPairKeyIndex(g1->get_id(), g2->get_id());
            //         const dataflow::LayoutCoord& coord1 = netlist_abstr->gateIdToCoord.at(g1->get_id());
            //         const dataflow::LayoutCoord& coord2 = netlist_abstr->gateIdToCoord.at(g2->get_id());

            //         // log_info("dataflow", "{} {} {} {}", coord1.x, coord1.y, coord2.x, coord2.y);
            //         // float pairDistance = netlist_abstr->ffToDistance.at(pairKey);

            //         float pairDistance = dataflow::coordDistance(coord1, coord2);

            //         log_info("dataflow", "Distance from {} (id {}) to {} (id {}), in group {}, is {}.",
            //                 g1->get_name(), g1->get_id(), g2->get_name(), g2->get_id(), groupId, pairDistance);
            //     }
            // }

            // log_info("dataflow", "Distances between FFs from different groups:");

            // for (std::size_t i = 0; i + 1 < firstFFs.size(); i++) {
            //     Gate* g1 = firstFFs[i];
            //     Gate* g2 = firstFFs[i + 1];

            //     u64 pairKey = dataflow::getPairKeyIndex(g1->get_id(), g2->get_id());
            //     const dataflow::LayoutCoord& coord1 = netlist_abstr->gateIdToCoord.at(g1->get_id());
            //     const dataflow::LayoutCoord& coord2 = netlist_abstr->gateIdToCoord.at(g2->get_id());
            //     // float pairDistance = netlist_abstr->ffToDistance.at(pairKey);
            //     float pairDistance = dataflow::coordDistance(coord1, coord2);

            //     log_info("dataflow", "Distance from {} (id {}) to {} (id {}), is {}.",
            //             g1->get_name(), g1->get_id(), g2->get_name(), g2->get_id(), pairDistance);
            // }

            // log_info("dataflow", "Mean distance of connected FFs: {}", netlist_abstr->meanDistance);
            // log_info("dataflow", "Median distance of connected FFs: {}", netlist_abstr->medianDistance);
        }
                

        // // Temporary test output for checking the successful loading of layout coordinate data
        // std::filesystem::create_directories(path);
        // std::ofstream ofs(path + "layout_coords_debug.txt");
        // std::size_t printed = 0;
        // for (const auto& [name, coord] : config.gateNameToCoord)
        // {
        //     // log_info("dataflow", "layout: {} ({}, {})", name, coord.x, coord.y);
        //     if (ofs.is_open())
        //     {
        //         ofs << name << " " << coord.x << " " << coord.y << "\n";
        //     }
        //     // if (++printed >= 20)
        //     // {
        //     //     break;
        //     // }
        // }
        // log_info("dataflow", "wrote layout debug sample to '{}'.", path + "layout_coords_debug.txt");

        return true;
    }

    std::vector<PluginParameter> GuiExtensionDataflow::get_parameter() const
    {
        std::vector<PluginParameter> retval;
        retval.push_back(PluginParameter(PluginParameter::String, "sizes", "Expected register size (optional)", "8,16,32"));
        retval.push_back(PluginParameter(PluginParameter::Integer, "min_group_size", "Minimum size of a group, smaller groups will be penalized (default: 8)", "8"));
        retval.push_back(PluginParameter(PluginParameter::ExistingDir, "output", "Directory for results (required)"));
        retval.push_back(PluginParameter(PluginParameter::Boolean, "register_stage_identification", "Enable register stage identification (default: off)", "false"));
        retval.push_back(PluginParameter(PluginParameter::Boolean, "write_txt", "Write a .txt file containing analysis results (default: on)", "true"));
        retval.push_back(PluginParameter(PluginParameter::Boolean, "create_modules", "Create modules for all registers (default: on)", "true"));
        retval.push_back(PluginParameter(PluginParameter::Boolean, "write_dot", "Write a .dot file describing the dataflow graph (not recommended for large netlist; default: off)", "false"));
        retval.push_back(PluginParameter(PluginParameter::PushButton, "exec", "Execute dataflow analysis"));
        return retval;
    }

    void GuiExtensionDataflow::set_parameter(const std::vector<PluginParameter>& params)
    {
        for (const PluginParameter& par : params)
        {
            if (par.get_tagname() == "sizes")
            {
                std::istringstream f(par.get_value());
                std::string s;
                while (std::getline(f, s, ','))
                {
                    m_expected_sizes.emplace_back(std::stoi(s));
                }
            }
            else if (par.get_tagname() == "min_group_size")
            {
                m_min_group_size = atoi(par.get_value().c_str());
            }
            else if (par.get_tagname() == "write_txt")
            {
                m_write_txt = (par.get_value() == "true");
            }
            else if (par.get_tagname() == "write_dot")
            {
                m_write_dot = (par.get_value() == "true");
            }
            else if (par.get_tagname() == "output")
            {
                m_output_path = par.get_value();
            }
            else if (par.get_tagname() == "create_modules")
            {
                m_create_modules = (par.get_value() == "true");
            }
            else if (par.get_tagname() == "register_stage_identification")
            {
                m_enable_stages = (par.get_value() == "true");
            }
            else if (par.get_tagname() == "exec")
            {
                m_button_clicked = (par.get_value() == "clicked");
            }
        }
    }

    void GuiExtensionDataflow::execute_function(std::string tag, Netlist* nl, const std::vector<u32>&, const std::vector<u32>&, const std::vector<u32>&)
    {
        UNUSED(tag);

        if (!m_button_clicked)
            return;
        if (!nl)
        {
            log_warning("dataflow", "Error setting paramater: no netlist loaded.");
            return;
        }

        if (GuiExtensionDataflow::s_progress_indicator_function)
        {
            GuiExtensionDataflow::s_progress_indicator_function(0, "dataflow analysis running ...");
        }

        dataflow::GuiLayoutLocker gll;

        auto config = dataflow::Configuration(nl)
                          .with_expected_sizes(m_expected_sizes)
                          .with_min_group_size(m_min_group_size)
                          .with_stage_identification(m_enable_stages)
                          .with_control_pin_types({PinType::clock, PinType::enable, PinType::reset, PinType::set})
                          .with_gate_types({GateTypeProperty::ff});
        auto grouping_res = dataflow::analyze(config);
        if (grouping_res.is_error())
        {
            log_error("dataflow", "dataflow analysis failed:\n{}", grouping_res.get_error().get());
            return;
        }
        auto grouping = grouping_res.get();
        std::filesystem::path dot_graph_written_to_path;

        if (m_write_dot)
        {
            if (const auto res = grouping.write_dot(m_output_path); res.is_error())
            {
                log_error("dataflow", "could not write .dot file:\n{}", res.get_error().get());
            }
            else
            {
                dot_graph_written_to_path = res.get();
            }
        }

        if (m_write_txt)
        {
            if (const auto res = grouping.write_txt(m_output_path); res.is_error())
            {
                log_error("dataflow", "could not write .txt file:\n{}", res.get_error().get());
            }
        }

        if (m_create_modules)
        {
            if (const auto res = grouping.create_modules(); res.is_error())
            {
                log_error("dataflow", "could not create modules:\n{}", res.get_error().get());
            }
        }

        // open in dot viewer must be called after modules got created
        if (!dot_graph_written_to_path.empty())
        {
            grouping.open_dot_in_viewer(dot_graph_written_to_path);
        }

        if (GuiExtensionDataflow::s_progress_indicator_function)
        {
            GuiExtensionDataflow::s_progress_indicator_function(100, "dataflow analysis finished");
        }
    }

    std::function<void(int, const std::string&)> GuiExtensionDataflow::s_progress_indicator_function = nullptr;

    void GuiExtensionDataflow::register_progress_indicator(std::function<void(int, const std::string&)> pif)
    {
        s_progress_indicator_function = pif;
    }

}    // namespace hal
