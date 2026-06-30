set_app_var sh_output_log_file  "dc_commands.[pid].log"

if {[catch {
    # Use environment variables for design and speed
    if {[info exists ::env(DESIGN)]} {
        set DESIGN $::env(DESIGN)
    } else {
        puts "ERROR: DESIGN environment variable not set"
        exit 1
    }

    if {[info exists ::env(SPEED)]} {
        set SPEED $::env(SPEED)
    } else {
        puts "ERROR: SPEED environment variable not set"
        exit 1
    }

    if {[info exists ::env(NETLIST_DIR)]} {
        set NETLIST_DIR $::env(NETLIST_DIR)
    } else {
        puts "ERROR: NETLIST_DIR environment variable not set"
        exit 1
    }

    # TODO change these to manipulate the netlist naming
    set TOOL "toolB"
    set AGE "new"
    set NETLIST_NAME [file join $NETLIST_DIR "${DESIGN}.${TOOL}.${AGE}.${SPEED}.v"]
    # set NETLIST_NAME "../$NETLIST_DIR/$DESIGN.$TOOL.$AGE.$SPEED.v"
    # set NETLIST_NAME "../netlists/$DESIGN.$TOOL.$AGE.$SPEED.v"

    # -------------------------------
    # Path Setup
    # -------------------------------
    set RTL_PATH "../designs/$DESIGN/"
    set LIB_PATH "../libs/asap7/"

    # -------------------------------
    # Helper Function: Recursive Glob
    # -------------------------------
    proc recursive_glob {path pattern} {
        set files {}
        foreach file [glob -nocomplain -directory $path *] {
            if {[file isdirectory $file]} {
                set files [concat $files [recursive_glob $file $pattern]]
            } elseif {[string match $pattern [file tail $file]]} {
                lappend files $file
            }
        }
        return $files
    }

    # -------------------------------
    # Tool Setup
    # -------------------------------
    # Library and LEF setup
    set LIB_LIST [glob -nocomplain ${LIB_PATH}/*.db]

    # -------------------------------
    # RTL File Collection
    # -------------------------------
    set RTL_LIST_V  [recursive_glob $RTL_PATH "*.v"]
    set RTL_LIST_SV [recursive_glob $RTL_PATH "*.sv"]

    # -------------------------------
    # Setup Search Paths
    # -------------------------------
    set search_path [list $LIB_PATH $RTL_PATH]

    # Set the libraries used to implement the design
    set target_library $LIB_LIST
    set link_library "* $target_library"

    # Define a library where our synthesized design files will be stored
    define_design_lib WORK -path "./work"

    # -------------------------------
    # HDL File Reading
    # -------------------------------
    
    # Syntax check the source files, and create library objects for the files for
    # design synthesis.
    if {[llength $RTL_LIST_V] > 0} {
        if {[catch {analyze -format verilog -lib WORK $RTL_LIST_V} err]} {
            puts "ERROR analyzing Verilog files: $err"
            exit 1
        }
    }


    if {[llength $RTL_LIST_SV] > 0} {
        if {[catch {analyze -format sverilog -lib WORK $RTL_LIST_SV} err]} {
            puts "ERROR analyzing SystemVerilog files: $err"
            exit 1
        }
    }

    # -------------------------------
    # Top-Level Elaboration
    # -------------------------------
    
    # Synthesize the design into a technology-independent design, and link the
    # design to library components and references to other modules in the design.
    if {![elaborate $DESIGN -lib WORK]} {
        exit 1
    }

    # Even though the elaborate command already performs linking, it succeeds even
    # if linking fails, so link is run again to check for this case.
    if {![link]} {
        exit 1
    }


    # Set the design to optimize as the top module. All modules in the hierarchy
    # below will also be optimized.
    current_design $DESIGN 
    set_flatten true

    # -------------------------------
    # Clock Setup Based on Speed
    # -------------------------------
    set_units -time ps

    if {$SPEED eq "fast"} {
        set PERIOD 1000
    } elseif {$SPEED eq "slow"} {
        set PERIOD 1000000
    } else {
        puts "Warning: Unknown speed '$SPEED', defaulting to fast (1000ps)."
        set PERIOD 1000
    }

    # Get all input ports
    set all_inputs [split [get_object_name [get_ports -filter "direction == in"]] " "]  
    set all_outputs [split [get_object_name [get_ports -filter "direction == out"]] " "] 
    set clock_candidates {}

    # Look for ports with names matching 'clk' or 'clock' (case-insensitive)
    foreach port $all_inputs {
        # set port_name [get_object_name $port]
        if {[string match -nocase "*clk*" $port] || [string match -nocase "*clock*" $port]} {
            lappend clock_candidates $port
        }
    }

    # Use the first found clock signal
    set CLK_PORT [lindex $clock_candidates 0]

    # Check for exactly one candidate
    if {[llength $clock_candidates] == 1} {
        puts "Detected clock: $CLK_PORT"
    } else {
        puts "ERROR: Unable to uniquely identify a clock signal. Found: $clock_candidates"
        puts "Chosen clock: $CLK_PORT"
        # exit 1
    }

    # puts "All input ports:"
    # foreach port $all_inputs {
    #     puts " - $port"
    # }

    create_clock -name "clk" -period $PERIOD [get_ports $CLK_PORT]
    set_input_delay -clock clk 1 [all_inputs]
    set_output_delay -clock clk [expr $PERIOD/2] [all_outputs]

    # report_clocks
    # report_timing_requirements
    # report_timing -max_paths 5

    # -------------------------------
    # Synthesis Steps
    # -------------------------------

    # Ensure hierarchy is flattened
    set_ungroup [get_designs *] -flatten

    if {![compile -gate_clock -map_effort medium -area_effort medium]} {
        exit 1
    }

    # optimize_netlist -area

    report_clocks
    report_timing_requirements
    report_timing -max_paths 5

} errMsg]} {
    puts stderr "ERROR during synthesis: $errMsg"
    exit 1
} else { # Only write netlist if there are no synthesis errors

    # -------------------------------
    # Design Verification
    # -------------------------------

    # Re-link to catch any missed issues
    if {![link]} {
        puts "ERROR: Linking failed after synthesis."
        exit 1
    }

    # Run check_design to catch unresolved modules, combinational loops, etc.
    set check_report "./check_design.rpt"
    redirect $check_report { check_design }

    set unresolved_count [llength [get_cells -hierarchical -filter "is_unresolved == true"]]
    if {$unresolved_count > 0} {
        puts "ERROR: Design has $unresolved_count unresolved references. See $check_report"
        exit 1
    }

    puts "Design passed check_design with no unresolved references."


    # -------------------------------
    # Force Flattening & Verification
    # -------------------------------

    # Removing the 'dont_touch' attribute from sub-designs
    puts "INFO: Checking for 'dont_touch' attributes on hierarchical cells..."
    set cells_to_ungroup [get_cells -hierarchical -filter "is_hierarchical == true"]
    if {[llength $cells_to_ungroup] > 0} {
        puts "INFO: Found hierarchical cells. Removing any 'dont_touch' attributes to allow flattening."
        remove_attribute $cells_to_ungroup "dont_touch"

        # Now, explicitly ungroup everything again to be certain
        puts "INFO: Forcing ungroup on all designs."
        if {![ungroup -all -flatten]} {
            puts "WARNING: Forceful ungroup command failed."
        }
    } else {
        puts "INFO: No hierarchical cells found to ungroup."
    }

    # --- DEBUGGING ---
    # Generate a report of the final hierarchy right before writing the netlist.
    # Check this file to see if submodules are still present.
    puts "INFO: Generating final hierarchy report to ./final_hierarchy.rpt"
    redirect ./final_hierarchy.rpt { report_hierarchy }
    # --- END DEBUGGING ---

    # -------------------------------
    # Write Synthesized Netlist
    # -------------------------------
    write -format verilog -hierarchy -output $NETLIST_NAME $DESIGN

    # Clean up tool banner headers
    exec sed -i {1,6d} $NETLIST_NAME

    # Compress the netlist to save space
    exec gzip $NETLIST_NAME --force

    report_timing > ./dc_timing.rpt
    report_area   > ./dc_area.rpt
    report_power  > ./dc_power.rpt
    report_cell   > ./dc_cell.rpt
    
    puts "test"

    # Exit dc shell
    exit 0
}

# -------------------------------
# Optional Reports
# -------------------------------
# report_timing > ./dc_timing.rpt
# report_area   > ./dc_area.rpt
# report_power  > ./dc_power.rpt