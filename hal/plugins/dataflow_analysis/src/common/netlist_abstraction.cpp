#include "dataflow_analysis/common/netlist_abstraction.h"

#include "dataflow_analysis/common/grouping.h"
#include "hal_core/netlist/gate.h"
#include "hal_core/netlist/netlist.h"
#include "hal_core/plugin_system/plugin_manager.h"
#include "hal_core/utilities/log.h"

namespace hal
{
    namespace dataflow
    {
        NetlistAbstraction::NetlistAbstraction(const Netlist* nl_arg) : nl(nl_arg)
        {
        }

        // DANA modification

        // Compute the index in triangular array (FF pair -> layout coordinate map)
        u32 NetlistAbstraction::getPairKeyIndex(u32 id1, u32 id2) const {
            // Triangular array does not leave any positions open for FFs connected to themselves
            // Therefore, handle this edge case by returning an invalid index 
            if (id1 == id2) {
                return -1;
            }

            // Cantor pairing function
            u32 a = std::min(id1, id2);
            u32 b = std::max(id1, id2);

            return b * (b - 1) / 2 + a;

            // // HAL gate IDs start at 1, triangular array expects 0-based dense indices.
            // u32 a = id1 - 1;
            // u32 b = id2 - 1;

            // if (a > b)
            //     std::swap(a, b);

            // return static_cast<u64>(a) * target_gates.size() - static_cast<u64>(a) * (a + 1) / 2 + static_cast<u64>(b - a - 1);
        }
    }    // namespace dataflow
}    // namespace hal
