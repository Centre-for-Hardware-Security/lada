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

    set TOP_MODULE   $::env(TOP_MODULE)
    set RTL_FILELIST $::env(RTL_FILELIST)
    set RTL_LANGUAGE $::env(RTL_LANGUAGE)

    # TODO change these to manipulate the netlist naming
    set TOOL "toolB"
    set AGE "new"
    set NETLIST_NAME [file join $NETLIST_DIR "${DESIGN}.${TOOL}.${AGE}.${SPEED}.v"]
    # set NETLIST_NAME "../$NETLIST_DIR/$DESIGN.$TOOL.$AGE.$SPEED.v"
    # set NETLIST_NAME "../netlists/$DESIGN.$TOOL.$AGE.$SPEED.v"

    # -------------------------------
    # Path Setup
    # -------------------------------
    set LIB_PATH "../../../../resynth/libs/asap7/"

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
    # Setup Search Paths
    # -------------------------------
    set search_path [list $LIB_PATH] 
    # $RTL_PATH]

    # Set the libraries used to implement the design
    set target_library $LIB_LIST
    set link_library "* $target_library"

    # Define a library where our synthesized design files will be stored
    define_design_lib WORK -path "./work"

    # -------------------------------
    # Handle include files if they exist
    # -------------------------------
    if {[info exists ::env(RTL_INCLUDE_FILELIST)] &&
        [file exists $::env(RTL_INCLUDE_FILELIST)]} {

        set include_fp [open $::env(RTL_INCLUDE_FILELIST) r]
        set include_text [read $include_fp]
        close $include_fp

        foreach include_dir [split $include_text "\n"] {
            set include_dir [string trim $include_dir]

            if {$include_dir ne "" && [file isdirectory $include_dir]} {
                lappend search_path $include_dir
            }
        }

        set search_path [lsort -unique $search_path]

        puts "RTL include directories:"
        foreach include_dir $search_path {
            puts "  $include_dir"
        }
    } else {
        puts "INFO: No RTL include file list was provided."
    }

    # -------------------------------
    # RTL File Collection from filelist
    # -------------------------------
    if {![file exists $RTL_FILELIST]} {
        puts "ERROR: RTL_FILELIST does not exist: $RTL_FILELIST"
        exit 1
    }

    set RTL_LIST_V    {}
    set RTL_LIST_SV   {}
    set RTL_LIST_VHDL {}

    set fp [open $RTL_FILELIST r]
    set filelist_data [split [read $fp] "\n"]
    close $fp

    foreach rtl_file $filelist_data {
        set rtl_file [string trim $rtl_file]
        if {$rtl_file eq ""} {
            continue
        }
        set ext [string tolower [file extension $rtl_file]]
        if {$ext eq ".v"} {
            lappend RTL_LIST_V $rtl_file
        } elseif {$ext eq ".sv"} {
            lappend RTL_LIST_SV $rtl_file
        } elseif {$ext eq ".vhd" || $ext eq ".vhdl"} {
            lappend RTL_LIST_VHDL $rtl_file
        } else {
            puts "WARNING: Ignoring unsupported RTL file extension: $rtl_file"
        }
    }

    puts "INFO: DESIGN       = $DESIGN"
    puts "INFO: TOP_MODULE   = $TOP_MODULE"
    puts "INFO: RTL_LANGUAGE = $RTL_LANGUAGE"
    puts "INFO: Verilog files       : [llength $RTL_LIST_V]"
    puts "INFO: SystemVerilog files : [llength $RTL_LIST_SV]"
    puts "INFO: VHDL files          : [llength $RTL_LIST_VHDL]"

    if {[llength $RTL_LIST_V] == 0 && [llength $RTL_LIST_SV] == 0 && [llength $RTL_LIST_VHDL] == 0} {
        puts "ERROR: No supported RTL files found in $RTL_FILELIST"
        exit 1
    }

    # -------------------------------
    # HDL File Reading
    # -------------------------------

    # Analyze Verilog files
    if {[llength $RTL_LIST_V] > 0} {
        if {[catch {
            analyze -format verilog -lib WORK $RTL_LIST_V
        } err]} {
            puts "ERROR analyzing Verilog files: $err"
            exit 1
        }
    }

    # Analyze SystemVerilog package files first
    set RTL_LIST_SV_PKG {}
    set RTL_LIST_SV_OTHER {}

    foreach f $RTL_LIST_SV {
        if {[regexp {pkg\.sv$} $f]} {
            lappend RTL_LIST_SV_PKG $f
        } else {
            lappend RTL_LIST_SV_OTHER $f
        }
    }

    puts "INFO: SystemVerilog package files : [llength $RTL_LIST_SV_PKG]"
    puts "INFO: SystemVerilog other files   : [llength $RTL_LIST_SV_OTHER]"

    if {[llength $RTL_LIST_SV_PKG] > 0} {
        if {[catch {
            analyze -format sverilog -lib WORK $RTL_LIST_SV_PKG
        } err]} {
            puts "ERROR analyzing SystemVerilog package files: $err"
            exit 1
        }
    }

    if {[llength $RTL_LIST_SV_OTHER] > 0} {
        if {[catch {
            analyze -format sverilog -lib WORK $RTL_LIST_SV_OTHER
        } err]} {
            puts "ERROR analyzing SystemVerilog files: $err"
            exit 1
        }
    }

    # Analyze VHDL files
    if {[llength $RTL_LIST_VHDL] > 0} {
        if {[catch {
            analyze -format vhdl -lib WORK $RTL_LIST_VHDL
        } err]} {
            puts "ERROR analyzing VHDL files: $err"
            exit 1
        }
    }


    # -------------------------------
    # Top-Level Elaboration
    # -------------------------------
    
    # Synthesize the design into a technology-independent design, and link the
    # design to library components and references to other modules in the design.
    if {![elaborate $TOP_MODULE -lib WORK]} {
        exit 1
    }
    # if {![elaborate $DESIGN -lib WORK]} {
    #     exit 1
    # }

    current_design $TOP_MODULE

    # Even though the elaborate command already performs linking, it succeeds even
    # if linking fails, so link is run again to check for this case.
    if {![link]} {
        exit 1
    }
 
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
    set_ungroup [get_designs *] true
    # set_ungroup [get_designs *] -flatten

    if {![compile -map_effort medium -area_effort medium -gate_clock]} {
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
    write -format verilog -hierarchy -output $NETLIST_NAME $TOP_MODULE 
    # $DESIGN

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