[nieece@Cadence41 asic_086_113_71]$ csh
[nieece@Cadence41 asic_086_113_71]$ source /home/install/cshrc

Welcome to Cadence tools Suite

[nieece@Cadence41 asic_086_113_71]$ nclaunch -new
nclaunch(64): 15.20-s086: (c) Copyright 1995-2020 Cadence Design Systems, Inc.
^C
[nieece@Cadence41 asic_086_113_71]$ genus
2026/05/09 11:07:07 WARNING This OS does not appear to be a Cadence supported Linux configuration.
2026/05/09 11:07:07 For more info, please run CheckSysConf in <cdsRoot/tools.lnx86/bin/checkSysConf <productId>
TMPDIR is being set to /tmp/genus_temp_26972_Cadence41_nieece_c8yQdY
Cadence Genus(TM) Synthesis Solution.
Copyright 2022 Cadence Design Systems, Inc. All rights reserved worldwide.
Cadence and the Cadence logo are registered trademarks and Genus is a trademark
of Cadence Design Systems, Inc. in the United States and other countries.

[11:07:07.388993] Configured Lic search path (21.01-s002): 5280@CADENCESERVER

Version: 21.14-s082_1, built Thu Jun 23 02:02:08 PDT 2022
Options: 
Date:    Sat May 09 11:07:07 2026
Host:    Cadence41 (x86_64 w/Linux 4.18.0-425.3.1.el8.x86_64) (12cores*20cpus*1physical cpu*12th Gen Intel(R) Core(TM) i7-12700 25600KB) (15883328KB)
PID:     26972
OS:      Red Hat Enterprise Linux release 8.7 (Ootpa)


[11:07:07.346912] Periodic Lic check successful
[11:07:07.346912] Feature usage summary:
[11:07:07.346912] Genus_Synthesis
Checking out license: Genus_Synthesis


***********************************************************************************************************
***********************************************************************************************************



Loading tool scripts...
Finished loading tool scripts (4 seconds elapsed).

WARNING: This version of the tool is 1415 days old.
@genus:root: 1> set_db / .init_lib_search_path {/home/install/FOUNDRY/digital/90nm/dig/lib/}
  Setting attribute of root '/': 'init_lib_search_path' = /home/install/FOUNDRY/digital/90nm/dig/lib/
1 /home/install/FOUNDRY/digital/90nm/dig/lib/
@genus:root: 2> set_db / .library "slow.lib"

Threads Configured:3

  Message Summary for Library slow.lib:
  *************************************
  Missing a function attribute in the output pin definition. [LBR-518]: 1
  Missing library level attribute. [LBR-516]: 1
  *************************************
 
Info    : Created nominal operating condition. [LBR-412]
        : Operating condition '_nominal_' was created for the PVT values (1.000000, 0.900000, 125.000000) in library 'slow.lib'.
        : The nominal operating condition is represented, either by the nominal PVT values specified in the library source (via nom_process,nom_voltage and nom_temperature respectively), or by the default PVT values (1.0,1.0,1.0).
  Setting attribute of root '/': 'library' = slow.lib
1 slow.lib
@genus:root: 3> set DESIGN smart_bgr
smart_bgr
@genus:root: 4> 
@genus:root: 4> read_hdl "smart_bgr.v"
@genus:root: 5> elaborate $DESIGN
  Library has 324 usable logic and 128 usable sequential lib-cells.
Info    : Elaborating Design. [ELAB-1]
        : Elaborating top-level block 'smart_bgr' from file 'smart_bgr.v'.
Warning : Using default parameter value for module elaboration. [CDFG-818]
        : Elaborating block 'smart_bgr' with default parameters value.
Info    : Done Elaborating Design. [ELAB-3]
        : Done elaborating 'smart_bgr'.
Checking for analog nets...
Check completed for analog nets.
Checking for source RTL...
Check completed for source RTL.
Running Unified Mux Engine Tricks...
Completed Unified Mux Engine Tricks

Stage: post_elab
--------------------------------------------------------
| Trick             | Accepts | Rejects | Runtime (ms) | 
--------------------------------------------------------
| ume_constant_bmux |       0 |       0 |         0.00 | 
--------------------------------------------------------
Starting clip mux common data inputs [v1.0] (stage: post_elab, startdef: smart_bgr, recur: true)
Completed clip mux common data inputs (accepts: 0, rejects: 0, runtime: 0.000s)
Starting clip the non-user hierarchies [v2.0] (stage: post_elab, startdef: smart_bgr, recur: true)
Completed clip the non-user hierarchies (accepts: 0, rejects: 0, runtime: 0.000s)

Stage: post_elab
---------------------------------------------------------
| Transform          | Accepts | Rejects | Runtime (ms) | 
---------------------------------------------------------
| hlo_clip_mux_input |       0 |       0 |         0.00 | 
| hlo_clip           |       0 |       0 |         0.00 | 
---------------------------------------------------------
UM:   flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                                                   elaborate
design:smart_bgr
@genus:root: 6> check_design -unresolved


 	 Check Design Report (c)
	 ------------------- 

  Unresolved References & Empty Modules
  ------------------------------------- 
No unresolved references in design 'smart_bgr'

No empty modules in design 'smart_bgr'

  Done Checking the design.
@genus:root: 7> read_sdc constraint_top.sdc
Error   : Could not interpret SDC command. [SDC-202] [read_sdc]
        : The TCL interpreter encountered the following error while processing line '5' of the SDC file 'constraint_top.sdc': extra characters after close-quote.
        : The 'read_sdc' command encountered a problem while trying to evaluate an SDC command. This SDC command will be added to the Tcl variable $::dc::sdc_failed_commands.
Error   : Could not interpret SDC command. [SDC-202] [read_sdc]
        : The TCL interpreter encountered the following error while processing line '6' of the SDC file 'constraint_top.sdc': extra characters after close-quote.
Statistics for commands executed by read_sdc:
 "create_clock"             - successful      1 , failed      0 (runtime  0.00)
 "get_clocks"               - successful      2 , failed      0 (runtime  0.00)
 "get_ports"                - successful      2 , failed      0 (runtime  0.00)
 "set_clock_transition"     - successful      2 , failed      0 (runtime  0.00)
 "set_clock_uncertainty"    - successful      1 , failed      0 (runtime  0.00)
Warning : One or more commands failed when these constraints were applied. [SDC-209]
        : The 'read_sdc' command encountered a problem while processing commands.
        : You can examine the failed commands or save them to a file by querying the Tcl variable $::dc::sdc_failed_commands.
read_sdc completed in 00:00:00 (hh:mm:ss)
@genus:root: 8> set_db syn_generic_effort medium
  Setting attribute of root '/': 'syn_generic_effort' = medium
1 medium
@genus:root: 9> set_db syn_map_effort medium
  Setting attribute of root '/': 'syn_map_effort' = medium
1 medium
@genus:root: 10> set_db syn_opt_effort medium
  Setting attribute of root '/': 'syn_opt_effort' = medium
1 medium
@genus:root: 11> syn_generic

Stage: pre_early_cg
------------------------------------------------
| Transform | Accepts | Rejects | Runtime (ms) | 
------------------------------------------------
------------------------------------------------
##Generic Timing Info for library domain: _default_ typical gate delay: 127.0 ps std_slew: 15.5 ps std_load: 7.0 fF
Starting mux data reorder optimization [v1.0] (stage: pre_to_gen_setup, startdef: smart_bgr, recur: true)
Completed mux data reorder optimization (accepts: 0, rejects: 0, runtime: 0.000s)

Stage: pre_to_gen_setup
------------------------------------------------------
| Transform       | Accepts | Rejects | Runtime (ms) | 
------------------------------------------------------
| hlo_mux_reorder |       0 |       0 |         0.00 | 
------------------------------------------------------
Info    : Deleting instances not driving any primary outputs. [GLO-34]
        : Deleting 1 hierarchical instance.
        : Optimizations such as constant propagation or redundancy removal could change the connections so a hierarchical instance does not drive any primary outputs anymore. To see the list of deleted hierarchical instances, set the 'information_level' attribute to 2 or above. If the message is truncated set the message attribute 'truncate' to false to see the complete list. To prevent this optimization, set the 'delete_unloaded_insts' root/subdesign attribute to 'false' or 'preserve' instance attribute to 'true'.
Info    : Synthesizing. [SYNTH-1]
        : Synthesizing 'smart_bgr' to generic gates using 'medium' effort.
PBS_Generic-Start - Elapsed_Time 0, CPU_Time 0.0
stamp 'PBS_Generic-Start' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
TNS Restructuring config: no_value at stage: generic applied.
Info    : Partition Based Synthesis execution skipped. [PHYS-752]
        : Design size is less than the partition size '100000' for distributed generic optimization to kick in.
Starting mux data reorder optimization [v1.0] (stage: pre_to_gen_setup, startdef: smart_bgr, recur: true)
Completed mux data reorder optimization (accepts: 0, rejects: 0, runtime: 0.000s)

Stage: pre_to_gen_setup
------------------------------------------------------
| Transform       | Accepts | Rejects | Runtime (ms) | 
------------------------------------------------------
| hlo_mux_reorder |       0 |       0 |         0.00 | 
------------------------------------------------------
Info    : Deleting instances not driving any primary outputs. [GLO-34]
        : Deleting 1 hierarchical instance.
Starting mux data reorder optimization [v1.0] (stage: post_to_gen_setup, startdef: smart_bgr, recur: true)
Completed mux data reorder optimization (accepts: 0, rejects: 0, runtime: 0.000s)

Stage: post_to_gen_setup
------------------------------------------------------
| Transform       | Accepts | Rejects | Runtime (ms) | 
------------------------------------------------------
| hlo_mux_reorder |       0 |       0 |         0.00 | 
------------------------------------------------------
Running Unified Mux Engine Tricks...
Completed Unified Mux Engine Tricks

Stage: pre_hlo_rtlopt
--------------------------------------------
| Trick | Accepts | Rejects | Runtime (ms) | 
--------------------------------------------
--------------------------------------------
Starting infer macro optimization [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed infer macro optimization (accepts: 0, rejects: 5, runtime: 0.000s)
Starting decode mux sandwich optimization [v2.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed decode mux sandwich optimization (accepts: 0, rejects: 0, runtime: 0.000s)
Starting decode mux optimization [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed decode mux optimization (accepts: 0, rejects: 0, runtime: 0.000s)
Starting chop wide muxes [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed chop wide muxes (accepts: 0, rejects: 0, runtime: 0.000s)
Starting common data mux cascade opt [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed common data mux cascade opt (accepts: 0, rejects: 0, runtime: 0.000s)
Starting mux input consolidation [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed mux input consolidation (accepts: 0, rejects: 0, runtime: 0.000s)
Starting constant-data mux optimization [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed constant-data mux optimization (accepts: 0, rejects: 0, runtime: 0.000s)
Starting chain-to-tree inequality transform [v2.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed chain-to-tree inequality transform (accepts: 0, rejects: 0, runtime: 0.000s)
Starting reconvergence optimization [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed reconvergence optimization (accepts: 0, rejects: 0, runtime: 0.001s)
Starting logic restructure optimization [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed logic restructure optimization (accepts: 0, rejects: 0, runtime: 0.000s)
Starting common select mux optimization [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed common select mux optimization (accepts: 0, rejects: 0, runtime: 0.000s)
Starting identity transform [v3.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed identity transform (accepts: 0, rejects: 0, runtime: 0.000s)
Starting reduce operator chain [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed reduce operator chain (accepts: 0, rejects: 0, runtime: 0.000s)
Starting common data mux cascade opt [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed common data mux cascade opt (accepts: 0, rejects: 0, runtime: 0.000s)
Starting mux input consolidation [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed mux input consolidation (accepts: 0, rejects: 0, runtime: 0.000s)
Starting optimize datapath elements [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed optimize datapath elements (accepts: 0, rejects: 0, runtime: 0.000s)
Starting datapath recasting [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed datapath recasting (accepts: 0, rejects: 0, runtime: 0.000s)
Starting clip mux common data inputs [v1.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed clip mux common data inputs (accepts: 0, rejects: 0, runtime: 0.000s)
Starting clip the non-user hierarchies [v2.0] (stage: pre_rtlopt, startdef: smart_bgr, recur: true)
Completed clip the non-user hierarchies (accepts: 0, rejects: 0, runtime: 0.000s)

Stage: pre_rtlopt
----------------------------------------------------------------
| Transform                 | Accepts | Rejects | Runtime (ms) | 
----------------------------------------------------------------
| hlo_infer_macro           |       0 |       5 |         0.00 | 
| hlo_decode_mux_sandwich   |       0 |       0 |         0.00 | 
| hlo_mux_decode            |       0 |       0 |         0.00 | 
| hlo_chop_mux              |       0 |       0 |         0.00 | 
| hlo_mux_cascade_opt       |       0 |       0 |         0.00 | 
| hlo_mux_consolidation     |       0 |       0 |         0.00 | 
| hlo_constant_mux_opt      |       0 |       0 |         0.00 | 
| hlo_inequality_transform  |       0 |       0 |         0.00 | 
| hlo_reconv_opt            |       0 |       0 |         1.00 | 
| hlo_restructure           |       0 |       0 |         0.00 | 
| hlo_common_select_muxopto |       0 |       0 |         0.00 | 
| hlo_identity_transform    |       0 |       0 |         0.00 | 
| hlo_reduce_operator_chain |       0 |       0 |         0.00 | 
| hlo_mux_cascade_opt       |       0 |       0 |         0.00 | 
| hlo_mux_consolidation     |       0 |       0 |         0.00 | 
| hlo_optimize_datapath     |       0 |       0 |         0.00 | 
| hlo_datapath_recast       |       0 |       0 |         0.00 | 
| hlo_clip_mux_input        |       0 |       0 |         0.00 | 
| hlo_clip                  |       0 |       0 |         0.00 | 
----------------------------------------------------------------
Running Unified Mux Engine Tricks...
Completed Unified Mux Engine Tricks

Stage: post_hlo_rtlopt
--------------------------------------------------
| Trick       | Accepts | Rejects | Runtime (ms) | 
--------------------------------------------------
| ume_runtime |       0 |       0 |         0.00 | 
--------------------------------------------------
Number of big hc bmuxes before = 0
Info    : Pre-processed datapath logic. [DPOPT-6]
        : No pre-processing optimizations applied to datapath logic in 'smart_bgr'.
Info    : Optimizing datapath logic. [DPOPT-1]
        : Optimizing datapath logic in 'smart_bgr'.
Info    : Implementing datapath configurations. [DPOPT-3]
        : Implementing datapath configurations for 'CDN_DP_region_0_0'
CSAGen Prep Share:0 Re-Write:0 Speculation: 0
MaxCSA: Successfully built Maximal CSA Expression Expr0
MaxCSA: Successfully built Maximal CSA Expression Expr1
CDN_DP_region_0_0 level = 0 loads = 0 drivers = 0
CDN_DP_region_0_0_c0 in smart_bgr: area: 3143226280 ,dp = 5 mux = 5 sg = slow         worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1
 skipped
CDN_DP_region_0_0_c1 in smart_bgr: area: 2700733260 ,dp = 5 mux = 5 sg = fast         worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1
 is current best
CDN_DP_region_0_0_c2 in smart_bgr: area: 2700733260 ,dp = 5 mux = 5 sg = very_slow    worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1
 is current best
CDN_DP_region_0_0_c3 in smart_bgr: area: 2700733260 ,dp = 5 mux = 5 sg = very_fast    worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1
 is current best
CDN_DP_region_0_0_c4 in smart_bgr: area: 2700733260 ,dp = 5 mux = 5 sg = very_fast    worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1
 is current best
CDN_DP_region_0_0_c5 in smart_bgr: area: 2700733260 ,dp = 5 mux = 5 sg = very_fast    worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1
 is current best
CDN_DP_region_0_0_c6 in smart_bgr: area: 2700733260 ,dp = 5 mux = 5 sg = very_fast    worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1
 is current best
CDN_DP_region_0_0_c7 in smart_bgr: area: 3818409595 ,dp = 5 mux = 5 sg = very_fast    worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1

Best config: CDN_DP_region_0_0_c6 in smart_bgr: area: 2700733260 ,dp = 5 mux = 5 sg = very_fast    worst_clk_period: -1.0000 
    wns: 0  norm_wns:  -1.0000 
    fail_endp: -1 
    tns:  0  tns_per_endp:  -1.0000   norm_tns_per_endp:  -1.0000 
    tns_sense_max:  -1.0000  tns_sense_avg:  -1.0000   tns_sense_num: -1
  Smallest config area : 2700733260.  Fastest config wns;  0
##>+----------------------------------------------------------------------------------------------------------------------------------------------------------------+
##>Summary table of configs (Best config is CDN_DP_region_0_0_c6)
##>+----------------------------------------------------------------------------------------------------------------------------------------------------------------+
##>                     0                  1                  2                  3                  4                  5                  6                  7            
##>+----------------------------------------------------------------------------------------------------------------------------------------------------------------+
##>           Area       3143226280         2700733260         2700733260         2700733260         2700733260         2700733260         2700733260         3818409595  
##>            WNS          +224.80            +396.80            +396.80            +396.80            +396.80            +396.80            +396.80            +178.90  
##>            TNS                0                  0                  0                  0                  0                  0                  0                  0  
##>    Num Rewrite                0                  0                  0                  0                  0                  0                  0                  0  
##>     Num Factor                0                  0                  0                  0                  0                  0                  0                  0  
##>      Num Share                0                  0                  0                  0                  0                  0                  0                  0  
##>   Num CmultCse                0                  0                  0                  0                  0                  0                  0                  0  
##>   Num Downsize                0                  0                  0                  0                  0                  0                  0                  0  
##>  Num Speculate                0                  0                  0                  0                  0                  0                  0                  0  
##>     Runtime(s)                0                  0                  0                  0                  0                  0                  0                  0  
+----------------------------------------------------------------------------------------------------------------------------------------------------------------+
##>
##>
##>+------------------------------------------------------------------------------------------------------------------------------------------------------------+
##>Optimization Step DEBUG Table for config CDN_DP_region_0_0_c6
##>
##>                          Step                        Area   ( % Chg)        WNS (Change)        TNS (Change)          Runtime (s)        Comment                   
##>+------------------------------------------------------------------------------------------------------------------------------------------------------------+
##>createMaxCarrySave              START             3143226280 (      )    107374407.20 (        )             0 (        )              
##> datapath_rewrite_one_def       START             3143226280 ( +0.00)    107374407.20 (   +0.00)             0 (       0)              
##>  fast_cse_elim                 START             3143226280 ( +0.00)    107374407.20 (   +0.00)             0 (       0)              
##>                                  END             3120338710 ( -0.73)    107374407.20 (   +0.00)             0 (       0)           0  
##>  fast_cse_elim                 START             3120338710 ( +0.00)    107374407.20 (   +0.00)             0 (       0)              
##>                                  END             3120338710 ( +0.00)    107374407.20 (   +0.00)             0 (       0)           0  
##>                                  END             3120338710 ( -0.73)    107374407.20 (   +0.00)             0 (       0)           0  
##> dpopt_share_one_def            START             3120338710 ( +0.00)    107374407.20 (   +0.00)             0 (       0)              
##>                                  END             3120338710 ( +0.00)    107374407.20 (   +0.00)             0 (       0)           0  
##> csa_opto                       START             3120338710 ( +0.00)    214748364.70 (+107373957.50)             0 (       0)              
##>                                  END             2998271670 ( -3.91)    214748364.70 (   +0.00)             0 (       0)           0  
##>                                  END             2998271670 ( -4.61)    214748364.70 (+107373957.50)             0 (       0)           0  
##>canonicalize_by_names           START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>datapath_rewrite_post_csa_one_  START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>datapath_csa_factoring_one_gde  START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>dpopt_share_one_def             START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>datapath_rewrite_post_share     START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>dp_combine_const_mult_with_com  START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>dp_operator_level_decompositio  START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>selective_flatten_dp_config     START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>createMaxCarrySave              START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##> datapath_rewrite_one_def       START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>  fast_cse_elim                 START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>  fast_cse_elim                 START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##> dpopt_share_one_def            START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##> csa_opto                       START             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>                                  END             2998271670 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>context_based_simplify          START             2983013290 ( -0.51)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2700733260 ( -9.46)    214748364.70 (   +0.00)             0 (       0)           0  
##>group_csa_final_adder_dp        START             2700733260 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2700733260 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>dpopt_flatten_critical_muxes_i  START             2700733260 ( +0.00)    214748364.70 (   +0.00)             0 (       0)              
##>                                  END             2700733260 ( +0.00)    214748364.70 (   +0.00)             0 (       0)           0  
##>create_score                    START             2700733260 ( +0.00)      396.80 (-214747967.90)             0 (       0)              
##>                                  END             2700733260 ( +0.00)      396.80 (   +0.00)             0 (       0)           0  
##>+------------------------------------------------------------------------------------------------------------------------------------------------------------+
Committed config: CDN_DP_region_0_0_c6
Info    : Done implementing datapath configurations. [DPOPT-4]
        : Selected 'very_fast' configuration 6 for module 'CDN_DP_region_0_0'.
          Optimizations applied to 'very_fast' configuration:
            rewriting(0), factoring(0), sharing(0), cmultcse(0), downsizing(0), speculation(0)
Info    : Done optimizing datapath logic. [DPOPT-2]
        : Done optimizing datapath logic in 'smart_bgr'.
Number of big hc bmuxes after = 0
Starting logic reduction [v1.0] (stage: post_rtlopt, startdef: smart_bgr, recur: true)
Completed logic reduction (accepts: 0, rejects: 0, runtime: 0.000s)
Starting mux data reorder optimization [v1.0] (stage: post_rtlopt, startdef: smart_bgr, recur: true)
Completed mux data reorder optimization (accepts: 0, rejects: 0, runtime: 0.000s)

Stage: post_rtlopt
----------------------------------------------------------
| Transform           | Accepts | Rejects | Runtime (ms) | 
----------------------------------------------------------
| hlo_logic_reduction |       0 |       0 |         0.00 | 
| hlo_mux_reorder     |       0 |       0 |         0.00 | 
----------------------------------------------------------
Starting mux speculation [v1.0] (stage: post_muxopt, startdef: smart_bgr, recur: true)
Starting speculation optimization
Completed speculation optimization (accepts:0)
Completed mux speculation (accepts: 0, rejects: 0, runtime: 0.008s)

Stage: post_muxopt
------------------------------------------------------
| Transform       | Accepts | Rejects | Runtime (ms) | 
------------------------------------------------------
| hlo_speculation |       0 |       0 |         8.00 | 
------------------------------------------------------
==================================
Stage : to_generic 
==================================
  =================
   Message Summary
  =================
--------------------------------------------------------------------------------
|    Id    |  Sev   |Count |                   Message Text                    |
--------------------------------------------------------------------------------
| CDFG-818 |Warning |    1 |Using default parameter value for module           |
|          |        |      | elaboration.                                      |
| CWD-19   |Info    |   30 |An implementation was inferred.                    |
| DPOPT-1  |Info    |    1 |Optimizing datapath logic.                         |
| DPOPT-2  |Info    |    1 |Done optimizing datapath logic.                    |
| DPOPT-3  |Info    |    1 |Implementing datapath configurations.              |
| DPOPT-4  |Info    |    1 |Done implementing datapath configurations.         |
| DPOPT-6  |Info    |    1 |Pre-processed datapath logic.                      |
| DPOPT-10 |Info    |    3 |Optimized a mux chain.                             |
| ELAB-1   |Info    |    1 |Elaborating Design.                                |
| ELAB-3   |Info    |    1 |Done Elaborating Design.                           |
| GB-6     |Info    |    2 |A datapath component has been ungrouped.           |
| GLO-34   |Info    |    2 |Deleting instances not driving any primary         |
|          |        |      | outputs.                                          |
|          |        |      |Optimizations such as constant propagation or      |
|          |        |      | redundancy removal could change the connections   |
|          |        |      | so a hierarchical instance does not drive any     |
|          |        |      | primary outputs anymore. To see the list of       |
|          |        |      | deleted hierarchical instances, set the           |
|          |        |      | 'information_level' attribute to 2 or above. If   |
|          |        |      | the message is truncated set the message          |
|          |        |      | attribute 'truncate' to false to see the complete |
|          |        |      | list. To prevent this optimization, set the       |
|          |        |      | 'delete_unloaded_insts' root/subdesign attribute  |
|          |        |      | to 'false' or 'preserve' instance attribute to    |
|          |        |      | 'true'.                                           |
| GLO-42   |Info    |    1 |Equivalent sequential instances have been merged.  |
|          |        |      |To prevent merging of sequential instances, set    |
|          |        |      | the 'optimize_merge_flops' and                    |
|          |        |      | 'optimize_merge_latches' root attributes to       |
|          |        |      | 'false' or the 'optimize_merge_seq' instance      |
|          |        |      | attribute to 'false'.                             |
| LBR-41   |Info    |    1 |An output library pin lacks a function attribute.  |
|          |        |      |If the remainder of this library cell's semantic   |
|          |        |      | checks are successful, it will be considered as a |
|          |        |      | timing-model                                      |
|          |        |      | (because one of its outputs does not have a valid |
|          |        |      | function.                                         |
| LBR-155  |Info    |  372 |Mismatch in unateness between 'timing_sense'       |
|          |        |      | attribute and the function.                       |
|          |        |      |The 'timing_sense' attribute will be respected.    |
| LBR-161  |Info    |    1 |Setting the maximum print count of this message to |
|          |        |      | 10 if information_level is less than 9.           |
| LBR-162  |Info    |  124 |Both 'pos_unate' and 'neg_unate' timing_sense arcs |
|          |        |      | have been processed.                              |
|          |        |      |Setting the 'timing_sense' to non_unate.           |
| LBR-170  |Info    |   32 |Ignoring specified timing sense.                   |
|          |        |      |Timing sense should never be set with              |
|          |        |      | 'rising_edge' or 'falling_edge' timing type.      |
| LBR-412  |Info    |    1 |Created nominal operating condition.               |
|          |        |      |The nominal operating condition is represented,    |
|          |        |      | either by the nominal PVT values specified in the |
|          |        |      | library source                                    |
|          |        |      | (via nom_process,nom_voltage and nom_temperature  |
|          |        |      | respectively)                                     |
|          |        |      | , or by the default PVT values (1.0,1.0,1.0).     |
| LBR-516  |Info    |    1 |Missing library level attribute.                   |
| LBR-518  |Info    |    1 |Missing a function attribute in the output pin     |
|          |        |      | definition.                                       |
| PHYS-752 |Info    |    1 |Partition Based Synthesis execution skipped.       |
| SDC-202  |Error   |    2 |Could not interpret SDC command.                   |
|          |        |      |The 'read_sdc' command encountered a problem while |
|          |        |      | trying to evaluate an SDC command. This SDC       |
|          |        |      | command will be added to the Tcl variable         |
|          |        |      | $::dc::sdc_failed_commands.                       |
| SDC-209  |Warning |    1 |One or more commands failed when these constraints |
|          |        |      | were applied.                                     |
|          |        |      |You can examine the failed commands or save them   |
|          |        |      | to a file by querying the Tcl variable            |
|          |        |      | $::dc::sdc_failed_commands.                       |
| SYNTH-1  |Info    |    1 |Synthesizing.                                      |
| TIM-1000 |Info    |    1 |Multimode clock gating check is disabled.          |
--------------------------------------------------------------------------------
Mapper: Libraries have:
	domain _default_: 324 combo usable cells and 128 sequential usable cells
Multi-threaded constant propagation [1|0] ...
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[31]'. The constant is '0'.
        : To prevent this optimization, set 'optimize_constant_feedback_seqs' root attribute to 'false'. The instance attribute 'optimize_constant_feedback_seq' controls this optimization. 
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'vref_reg[0]'. The constant is '0'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[31]'.
        : To prevent this optimization, set the 'optimize_constant_0_flops' root attribute to 'false' or 'optimize_constant_0_seq' instance attribute to 'false'. You can also see the complete list of deleted sequential with command "report sequential -deleted" (on Reason "constant0").
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'vref_reg[0]'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[30]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[29]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[28]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[27]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[26]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[25]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[24]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[23]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[22]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[21]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[20]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[19]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[18]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[17]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[16]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[15]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[14]'. The constant is '0'.
Info    : Replacing the synchronous part of an always feeding back flip-flop with a logic constant. [GLO-45]
        : The instance is 'startup_counter_reg[13]'. The constant is '0'.
Warning : Maximum message print count reached. [MESG-11]
        : Maximum print count of '20' reached for message 'GLO-45'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[4]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[5]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[6]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[7]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[8]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[9]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[10]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[11]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[12]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[13]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[14]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[15]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[16]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[17]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[18]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[19]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[20]'.
Info    : Replacing a flip-flop with a logic constant 0. [GLO-12]
        : The instance is 'startup_counter_reg[21]'.
Warning : Maximum message print count reached. [MESG-11]
        : Maximum print count of '20' reached for message 'GLO-12'.
Info    : Deleting instances not driving any primary outputs. [GLO-34]
        : Deleting 29 sequential instances.
Multi-threaded Virtual Mapping    (8 threads per ST process, 8 of 20 CPUs usable)
==================================
Stage : first_condense 
==================================
  =================
   Message Summary
  =================
--------------------------------------------------------------------------------
|   Id   |Sev  |Count |                     Message Text                       |
--------------------------------------------------------------------------------
| GB-6   |Info |    5 |A datapath component has been ungrouped.                |
| GLO-12 |Info |   29 |Replacing a flip-flop with a logic constant 0.          |
|        |     |      |To prevent this optimization, set the                   |
|        |     |      | 'optimize_constant_0_flops' root attribute to 'false'  |
|        |     |      | or 'optimize_constant_0_seq' instance attribute to     |
|        |     |      | 'false'. You can also see the complete list of deleted |
|        |     |      | sequential with command 'report sequential -deleted'   |
|        |     |      | (on Reason 'constant0').                               |
| GLO-34 |Info |    1 |Deleting instances not driving any primary outputs.     |
|        |     |      |Optimizations such as constant propagation or           |
|        |     |      | redundancy removal could change the connections so a   |
|        |     |      | hierarchical instance does not drive any primary       |
|        |     |      | outputs anymore. To see the list of deleted            |
|        |     |      | hierarchical instances, set the 'information_level'    |
|        |     |      | attribute to 2 or above. If the message is truncated   |
|        |     |      | set the message attribute 'truncate' to false to see   |
|        |     |      | the complete list. To prevent this optimization, set   |
|        |     |      | the 'delete_unloaded_insts' root/subdesign attribute   |
|        |     |      | to 'false' or 'preserve' instance attribute to 'true'. |
| GLO-45 |Info |   29 |Replacing the synchronous part of an always feeding     |
|        |     |      | back flip-flop with a logic constant.                  |
|        |     |      |To prevent this optimization, set                       |
|        |     |      | 'optimize_constant_feedback_seqs' root attribute to    |
|        |     |      | 'false'. The instance attribute                        |
|        |     |      | 'optimize_constant_feedback_seq' controls this         |
|        |     |      | optimization.                                          |
--------------------------------------------------------------------------------
 
Global mapping target info
==========================
Cost Group 'clk' target slack:    56 ps
Target path end-point (Pin: vref_reg[9]/d)


State Retention Synthesis Status
================================

Category                        Flops   Percentage
--------------------------------------------------
Total instances                    17        100.0
Excluded from State Retention      17        100.0
    - Will not convert             17        100.0
      - Preserved                   0          0.0
      - Power intent excluded      17        100.0
    - Could not convert             0          0.0
      - Scan type                   0          0.0
      - No suitable cell            0          0.0
State Retention instances           0          0.0
--------------------------------------------------

PBS_Generic_Opt-Post - Elapsed_Time 2, CPU_Time 1.892265
stamp 'PBS_Generic_Opt-Post' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) | 100.0(100.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
PBS_Generic-Postgen HBO Optimizations - Elapsed_Time 0, CPU_Time 0.0
stamp 'PBS_Generic-Postgen HBO Optimizations' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) | 100.0(100.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
##>=================== Cadence Confidential (Generic-Logical) ===================
##>=================== Cadence Confidential (Generic-Logical) ===================
##>Main Thread Summary:
##>----------------------------------------------------------------------------------------
##>STEP                           Elapsed       WNS       TNS     Insts      Area    Memory
##>----------------------------------------------------------------------------------------
##>G:Initial                            0         -         -       995      8254       346
##>G:Setup                              0         -         -         -         -         -
##>G:Launch ST                          0         -         -         -         -         -
##>G:Design Partition                   0         -         -         -         -         -
##>G:Create Partition Netlists          0         -         -         -         -         -
##>G:Init Power                         0         -         -         -         -         -
##>G:Budgeting                          0         -         -         -         -         -
##>G:Derenv-DB                          0         -         -         -         -         -
##>G:Debug Outputs                      0         -         -         -         -         -
##>G:ST loading                         0         -         -         -         -         -
##>G:Distributed                        0         -         -         -         -         -
##>G:Timer                              0         -         -         -         -         -
##>G:Assembly                           0         -         -         -         -         -
##>G:DFT                                0         -         -         -         -         -
##>G:Const Prop                         0         -         -       170      1617       346
##>G:Misc                               2
##>----------------------------------------------------------------------------------------
##>Total Elapsed                        2
##>========================================================================================
Info    : Done synthesizing. [SYNTH-2]
        : Done synthesizing 'smart_bgr' to generic gates.
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                                                   syn_gen
@genus:root: 12> syn_map
##Generic Timing Info for library domain: _default_ typical gate delay: 127.0 ps std_slew: 15.5 ps std_load: 7.0 fF
Info    : Mapping. [SYNTH-4]
        : Mapping 'smart_bgr' using 'medium' effort.
Mapper: Libraries have:
	domain _default_: 324 combo usable cells and 128 sequential usable cells
Configuring mapper costing (none)
TNS Restructuring config: no_value at stage: map applied.
PBS_TechMap-Start - Elapsed_Time 0, CPU_Time 0.0
stamp 'PBS_TechMap-Start' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) | 100.0(100.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
PBS_TechMap-Premap HBO Optimizations - Elapsed_Time 0, CPU_Time 0.0
stamp 'PBS_TechMap-Premap HBO Optimizations' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) | 100.0(100.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Premap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
Info    : Partition Based Synthesis execution skipped. [PHYS-752]
        : Design size is less than the partition size '100000' for distributed mapping optimization to kick in.
Mapper: Libraries have:
	domain _default_: 324 combo usable cells and 128 sequential usable cells
Multi-threaded Virtual Mapping    (8 threads, 8 of 20 CPUs usable)
==================================
Stage : first_condense 
==================================
  =================
   Message Summary
  =================
-----------------------------------------------------------------------
|    Id    |Sev  |Count |                Message Text                 |
-----------------------------------------------------------------------
| PHYS-752 |Info |    1 |Partition Based Synthesis execution skipped. |
| SYNTH-2  |Info |    1 |Done synthesizing.                           |
| SYNTH-4  |Info |    1 |Mapping.                                     |
-----------------------------------------------------------------------
 
Global mapping target info
==========================
Cost Group 'clk' target slack:    56 ps
Target path end-point (Pin: vref_reg[8]/d)

Multi-threaded Virtual Mapping    (8 threads, 8 of 20 CPUs usable)
Multi-threaded Technology Mapping (8 threads, 8 of 20 CPUs usable)
 
Global mapping status
=====================
                                   Group   
                                  Tot Wrst 
                           Total  Weighted 
Operation                   Area   Slacks  
 global_map                  750        0 

    Cost Group            Target    Slack    Diff.  Constr.
-----------------------------------------------------------
           clk                56      328              2000 

 
Global incremental target info
==============================
Cost Group 'clk' target slack:    37 ps
Target path end-point (Pin: vref_reg[11]/D (DFFRHQX1/D))

 
Global incremental optimization status
======================================
                                   Group   
                                  Tot Wrst 
                           Total  Weighted 
Operation                   Area   Slacks  
 global_incr                 740        0 

    Cost Group            Target    Slack    Diff.  Constr.
-----------------------------------------------------------
           clk                37      334              2000 


State Retention Synthesis Status
================================

Category                        Flops   Percentage
--------------------------------------------------
Total instances                    17        100.0
Excluded from State Retention      17        100.0
    - Will not convert             17        100.0
      - Preserved                   0          0.0
      - Power intent excluded      17        100.0
    - Could not convert             0          0.0
      - Scan type                   0          0.0
      - No suitable cell            0          0.0
State Retention instances           0          0.0
--------------------------------------------------

INFO: skipping constant propagation
PBS_Techmap-Global Mapping - Elapsed_Time 1, CPU_Time -0.260046
stamp 'PBS_Techmap-Global Mapping' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) | 115.9( 66.7) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Premap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:33) |  00:00:00(00:00:01) | -15.9( 33.3) |   11:07:42 (May09) |  346.3 MB | PBS_Techmap-Global Mapping
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
Warning : Command 'commit_power_intent' cannot proceed as there is no power intent loaded. [CPI-506]
        : Command 'commit_power_intent' requires a valid power_intent to be loaded.
Info    : Wrote formal verification information. [CFM-5]
        : Wrote 'fv/smart_bgr/fv_map.fv.json' for netlist 'fv/smart_bgr/fv_map.v.gz'.
Info    : Wrote dofile. [CFM-1]
        : Dofile is 'fv/smart_bgr/rtl_to_fv_map.do'.
        : Alias mapping flow is enabled.
PBS_TechMap-Datapath Postmap Operations - Elapsed_Time 0, CPU_Time 1.0
stamp 'PBS_TechMap-Datapath Postmap Operations' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) |  71.9( 66.7) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Premap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:33) |  00:00:00(00:00:01) |  -9.9( 33.3) |   11:07:42 (May09) |  346.3 MB | PBS_Techmap-Global Mapping
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:01(00:00:00) |  38.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Datapath Postmap Operations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
PBS_TechMap-Postmap HBO Optimizations - Elapsed_Time 0, CPU_Time -0.00038300000000024426
stamp 'PBS_TechMap-Postmap HBO Optimizations' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) |  71.9( 66.7) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Premap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:33) |  00:00:00(00:00:01) |  -9.9( 33.3) |   11:07:42 (May09) |  346.3 MB | PBS_Techmap-Global Mapping
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:01(00:00:00) |  38.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Datapath Postmap Operations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |  -0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
 Doing ConstProp on design:smart_bgr ... 

Time taken by ConstProp Step: 00:00:00
PBS_TechMap-Postmap Clock Gating - Elapsed_Time 0, CPU_Time 0.0
stamp 'PBS_TechMap-Postmap Clock Gating' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) |  71.9( 66.7) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Premap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:33) |  00:00:00(00:00:01) |  -9.9( 33.3) |   11:07:42 (May09) |  346.3 MB | PBS_Techmap-Global Mapping
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:01(00:00:00) |  38.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Datapath Postmap Operations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |  -0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap Clock Gating
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
-------------------------------------------------------------------------------
 hi_fo_buf                   740        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
       hi_fo_buf         0  (        0 /        0 )  0.00

 
Incremental optimization status
===============================
                                   Group   
                                  Tot Wrst     Total DRC Total
                           Total  Weighted      Neg       Max 
Operation                   Area   Slacks      Slack      Cap 
 init_delay                  740        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
       crit_upsz         0  (        0 /        0 )  0.00
    plc_bal_star         0  (        0 /        0 )  0.00
     drc_buftimb         0  (        0 /        0 )  0.00
          plc_st         0  (        0 /        0 )  0.00
    plc_st_fence         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
      plc_laf_st         0  (        0 /        0 )  0.00
 plc_laf_st_fence         0  (        0 /        0 )  0.00
     drc_buftims         0  (        0 /        0 )  0.00
            fopt         0  (        0 /        0 )  0.00
   plc_laf_lo_st         0  (        0 /        0 )  0.00
       plc_lo_st         0  (        0 /        0 )  0.00
        mb_split         0  (        0 /        0 )  0.00

 
Local TNS optimization status
=============================
                                   Group   
                                  Tot Wrst     Total DRC Total
                           Total  Weighted      Neg       Max 
Operation                   Area   Slacks      Slack      Cap 
 init_tns                    740        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
    plc_bal_star         0  (        0 /        0 )  0.00
     drc_buftimb         0  (        0 /        0 )  0.00
     drc_buftims         0  (        0 /        0 )  0.00
       crit_upsz         0  (        0 /        0 )  0.00
   plc_laf_lo_st         0  (        0 /        0 )  0.00
       plc_lo_st         0  (        0 /        0 )  0.00
            fopt         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
        setup_dn         0  (        0 /        0 )  0.00
        mb_split         0  (        0 /        0 )  0.00

PBS_TechMap-Postmap Cleanup - Elapsed_Time 0, CPU_Time -0.0006319999999995218
stamp 'PBS_TechMap-Postmap Cleanup' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) |  71.9( 66.7) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Premap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:33) |  00:00:00(00:00:01) |  -9.9( 33.3) |   11:07:42 (May09) |  346.3 MB | PBS_Techmap-Global Mapping
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:01(00:00:00) |  38.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Datapath Postmap Operations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |  -0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap Clock Gating
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |  -0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap Cleanup
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
PBS_Techmap-Post_MBCI - Elapsed_Time 0, CPU_Time 0.0
stamp 'PBS_Techmap-Post_MBCI' being created for table 'pbs_debug'

  Total Time (Wall) |  Stage Time (Wall)  |   % (Wall)   |    Date - Time     |  Memory   | Stage
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:05(00:00:30) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:39 (May09) |  346.3 MB | PBS_Generic-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:01(00:00:02) |  71.9( 66.7) |   11:07:41 (May09) |  346.3 MB | PBS_Generic_Opt-Post
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_Generic-Postgen HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Start
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:32) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:41 (May09) |  346.3 MB | PBS_TechMap-Premap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:06(00:00:33) |  00:00:00(00:00:01) |  -9.9( 33.3) |   11:07:42 (May09) |  346.3 MB | PBS_Techmap-Global Mapping
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:01(00:00:00) |  38.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Datapath Postmap Operations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |  -0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap HBO Optimizations
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap Clock Gating
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |  -0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_TechMap-Postmap Cleanup
--------------------+---------------------+--------------+--------------------+-----------+----------------------
 00:00:07(00:00:33) |  00:00:00(00:00:00) |   0.0(  0.0) |   11:07:42 (May09) |  346.3 MB | PBS_Techmap-Post_MBCI
--------------------+---------------------+--------------+--------------------+-----------+----------------------
Number of threads: 8 * 1   (id: pbs_debug, time_info v1.57)
Info: (*N*) indicates data that was populated from previously saved time_info database
Info: CPU time includes time of parent + longest thread
##>=================== Cadence Confidential (Mapping-Logical) ===================
##>Main Thread Summary:
##>----------------------------------------------------------------------------------------
##>STEP                           Elapsed       WNS       TNS     Insts      Area    Memory
##>----------------------------------------------------------------------------------------
##>M:Initial                            0         -         -       170      1617       346
##>M:Pre Cleanup                        0         -         -       170      1617       346
##>M:Setup                              0         -         -         -         -         -
##>M:Launch ST                          0         -         -         -         -         -
##>M:Design Partition                   0         -         -         -         -         -
##>M:Create Partition Netlists          0         -         -         -         -         -
##>M:Init Power                         0         -         -         -         -         -
##>M:Budgeting                          0         -         -         -         -         -
##>M:Derenv-DB                          0         -         -         -         -         -
##>M:Debug Outputs                      0         -         -         -         -         -
##>M:ST loading                         0         -         -         -         -         -
##>M:Distributed                        0         -         -         -         -         -
##>M:Timer                              0         -         -         -         -         -
##>M:Assembly                           0         -         -         -         -         -
##>M:DFT                                0         -         -         -         -         -
##>M:DP Operations                      0         -         -       111       740       346
##>M:Const Prop                         0       333         0       111       740       346
##>M:Cleanup                            0       333         0       111       740       346
##>M:MBCI                               0         -         -       111       740       346
##>M:Const Gate Removal                 0         -         -         -         -         -
##>M:Misc                               1
##>----------------------------------------------------------------------------------------
##>Total Elapsed                        1
##>========================================================================================
Info    : Done mapping. [SYNTH-5]
        : Done mapping 'smart_bgr'.
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                                                   syn_map
@genus:root: 13> syn_opt
Info    : Incrementally optimizing. [SYNTH-7]
        : Incrementally optimizing 'smart_bgr' using 'medium' effort.
 
Incremental optimization status
===============================
                                   Group   
                                  Tot Wrst     Total DRC Total
                           Total  Weighted      Neg       Max 
Operation                   Area   Slacks      Slack      Cap 
 init_iopt                   740        0         0         0
-------------------------------------------------------------------------------
 const_prop                  740        0         0         0
 
Incremental optimization status
===============================
                                   Group   
                                  Tot Wrst     Total DRC Total
                           Total  Weighted      Neg       Max 
Operation                   Area   Slacks      Slack      Cap 
 init_delay                  740        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
       crit_upsz         0  (        0 /        0 )  0.00
    plc_bal_star         0  (        0 /        0 )  0.00
     drc_buftimb         0  (        0 /        0 )  0.00
          plc_st         0  (        0 /        0 )  0.00
    plc_st_fence         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
      plc_laf_st         0  (        0 /        0 )  0.00
 plc_laf_st_fence         0  (        0 /        0 )  0.00
     drc_buftims         0  (        0 /        0 )  0.00
   plc_laf_lo_st         0  (        0 /        0 )  0.00
       plc_lo_st         0  (        0 /        0 )  0.00
            fopt         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
            fopt         0  (        0 /        0 )  0.00
        setup_dn         0  (        0 /        0 )  0.00
         buf2inv         0  (        0 /        0 )  0.00
        mb_split         0  (        0 /        0 )  0.00
             exp         0  (        0 /        0 )  0.00
       gate_deco         0  (        0 /        0 )  0.00
       gcomp_tim         0  (        0 /        0 )  0.00
  inv_pair_2_buf         0  (        0 /        0 )  0.00

 init_drc                    740        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
          plc_st         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
        drc_bufs         0  (        0 /        0 )  0.00
        drc_fopt         0  (        0 /        0 )  0.00
        drc_bufb         0  (        0 /        0 )  0.00
      simple_buf         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
       crit_upsz         0  (        0 /        0 )  0.00


           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
          plc_st         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
      drc_buf_sp         0  (        0 /        0 )  0.00
        drc_bufs         0  (        0 /        0 )  0.00
        drc_fopt         0  (        0 /        0 )  0.00
        drc_bufb         0  (        0 /        0 )  0.00
      simple_buf         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
       crit_upsz         0  (        0 /        0 )  0.00


           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
          plc_st         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
      drc_buf_sp         0  (        0 /        0 )  0.00
        drc_bufs         0  (        0 /        0 )  0.00
        drc_fopt         0  (        0 /        0 )  0.00
        drc_bufb         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
       crit_upsz         0  (        0 /        0 )  0.00

 init_tns                    740        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
    plc_bal_star         0  (        0 /        0 )  0.00
     drc_buftimb         0  (        0 /        0 )  0.00
     drc_buftims         0  (        0 /        0 )  0.00
       crit_upsz         0  (        0 /        0 )  0.00
   plc_laf_lo_st         0  (        0 /        0 )  0.00
       plc_lo_st         0  (        0 /        0 )  0.00
            fopt         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
        setup_dn         0  (        0 /        0 )  0.00
         buf2inv         0  (        0 /        0 )  0.00
        mb_split         0  (        0 /        0 )  0.00

 init_area                   740        0         0         0
 rem_inv_qb                  737        0         0         0
 glob_area                   733        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
           undup         0  (        0 /        0 )  0.00
         rem_buf         0  (        0 /        0 )  0.00
         rem_inv         0  (        0 /        0 )  0.00
        merge_bi         0  (        0 /        0 )  0.00
      rem_inv_qb         4  (        1 /        1 )  0.00
        io_phase         0  (        0 /        0 )  0.00
       gate_comp         3  (        0 /        0 )  0.01
       gcomp_mog         0  (        0 /        0 )  0.00
       glob_area        14  (        8 /       14 )  0.00
       area_down         0  (        0 /        0 )  0.00
      size_n_buf         0  (        0 /        0 )  0.00
  gate_deco_area         0  (        0 /        0 )  0.00
         rem_buf         0  (        0 /        0 )  0.00
         rem_inv         0  (        0 /        0 )  0.00
        merge_bi         0  (        0 /        0 )  0.00
      rem_inv_qb         0  (        0 /        0 )  0.00

 
Incremental optimization status
===============================
                                   Group   
                                  Tot Wrst     Total DRC Total
                           Total  Weighted      Neg       Max 
Operation                   Area   Slacks      Slack      Cap 
 init_delay                  733        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
       crit_upsz         0  (        0 /        0 )  0.00
    plc_bal_star         0  (        0 /        0 )  0.00
     drc_buftimb         0  (        0 /        0 )  0.00
          plc_st         0  (        0 /        0 )  0.00
    plc_st_fence         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
      plc_laf_st         0  (        0 /        0 )  0.00
 plc_laf_st_fence         0  (        0 /        0 )  0.00
     drc_buftims         0  (        0 /        0 )  0.00
   plc_laf_lo_st         0  (        0 /        0 )  0.00
       plc_lo_st         0  (        0 /        0 )  0.00
            fopt         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
            fopt         0  (        0 /        0 )  0.00
        setup_dn         0  (        0 /        0 )  0.00
         buf2inv         0  (        0 /        0 )  0.00
        mb_split         0  (        0 /        0 )  0.00
             exp         0  (        0 /        0 )  0.00
       gate_deco         0  (        0 /        0 )  0.00
       gcomp_tim         0  (        0 /        0 )  0.00
  inv_pair_2_buf         0  (        0 /        0 )  0.00

 init_drc                    733        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
          plc_st         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
        drc_bufs         0  (        0 /        0 )  0.00
        drc_fopt         0  (        0 /        0 )  0.00
        drc_bufb         0  (        0 /        0 )  0.00
      simple_buf         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
       crit_upsz         0  (        0 /        0 )  0.00


           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
          plc_st         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
        drc_bufs         0  (        0 /        0 )  0.00
        drc_fopt         0  (        0 /        0 )  0.00
        drc_bufb         0  (        0 /        0 )  0.00
      simple_buf         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
       crit_upsz         0  (        0 /        0 )  0.00


           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
          plc_st         0  (        0 /        0 )  0.00
        plc_star         0  (        0 /        0 )  0.00
        drc_bufs         0  (        0 /        0 )  0.00
        drc_fopt         0  (        0 /        0 )  0.00
        drc_bufb         0  (        0 /        0 )  0.00
             dup         0  (        0 /        0 )  0.00
       crit_dnsz         0  (        0 /        0 )  0.00
       crit_upsz         0  (        0 /        0 )  0.00

 init_area                   733        0         0         0

           Trick     Calls     Accepts   Attempts    Time(secs) 
-----------------------------------------------------------
           undup         0  (        0 /        0 )  0.00
         rem_buf         0  (        0 /        0 )  0.00
         rem_inv         0  (        0 /        0 )  0.00
        merge_bi         0  (        0 /        0 )  0.00
      rem_inv_qb         0  (        0 /        0 )  0.00
        io_phase         0  (        0 /        0 )  0.00
       gate_comp         3  (        0 /        0 )  0.01
       gcomp_mog         0  (        0 /        0 )  0.00
       glob_area        10  (        0 /       10 )  0.00
       area_down         0  (        0 /        0 )  0.00
      size_n_buf         0  (        0 /        0 )  0.00
  gate_deco_area         0  (        0 /        0 )  0.00

==================================
Stage : incr_opt 
==================================
  =================
   Message Summary
  =================
--------------------------------------------------------------------------------
|   Id    |  Sev   |Count |                   Message Text                     |
--------------------------------------------------------------------------------
| CFM-1   |Info    |    1 |Wrote dofile.                                       |
| CFM-5   |Info    |    1 |Wrote formal verification information.              |
| CPI-506 |Warning |    1 |Command 'commit_power_intent' cannot proceed as     |
|         |        |      | there is no power intent loaded.                   |
| PA-7    |Info    |    4 |Resetting power analysis results.                   |
|         |        |      |All computed switching activities are removed.      |
| SYNTH-5 |Info    |    1 |Done mapping.                                       |
| SYNTH-7 |Info    |    1 |Incrementally optimizing.                           |
--------------------------------------------------------------------------------
Info    : Done incrementally optimizing. [SYNTH-8]
        : Done incrementally optimizing 'smart_bgr'.
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                                                   syn_opt
@genus:root: 14> 
@genus:root: 14> write_hdl > smart_bgr_netlist.v
@genus:root: 15> write_sdc > smart_bgr_sdc.sdc
Finished SDC export (command execution time mm:ss (real) = 00:00).
@genus:root: 16> 
@genus:root: 16> report_timing > smart_bgr_timing.rpt
@genus:root: 17> report_power > smart_bgr_power.rpt
Info    : Joules engine is used. [RPT-16]
        : Joules engine is being used for the command report_power.
Info   : ACTP-0001 [ACTPInfo] Activity propagation started for stim#0 netlist
       : smart_bgr
Info   : ACTP-0009 [ACTPInfo] Activity Propagation Progress Report : 100%
Info   : ACTP-0001 Activity propagation ended for stim#0
Info   : PWRA-0001 [PwrInfo] compute_power effective options 
       : -mode : vectorless
       : -skip_propagation : 1
       : -frequency_scaling_factor : 1.0
       : -use_clock_freq : stim
       : -stim :/stim#0
       : -fromGenus : 1
Info   : ACTP-0001 Timing initialization started
Info   : ACTP-0001 Timing initialization ended
Info   : PWRA-0002 [PwrInfo] Skipping activity propagation due to -skip_ap
       : option....
Warning: PWRA-0302 [PwrWarn] Frequency scaling is not applicable for vectorless
       : flow. Ignoring frequency scaling.
Warning: PWRA-0304 [PwrWarn] -stim option is not applicable with vectorless mode
       : of power analysis, ignored this option.
Info   : PWRA-0002 Started 'vectorless' power computation.
Info   : PWRA-0009 [PwrInfo] Power Computation Progress Report : 100%
Info   : PWRA-0002 Finished power computation.
Info   : PWRA-0007 [PwrInfo] Completed successfully.
       : Info=6, Warn=2, Error=0, Fatal=0
Output file: smart_bgr_power.rpt
@genus:root: 18> report_area > smart_bgr_area.rpt
@genus:root: 19> report_gates > smart_bgr_gate.rpt
@genus:root: 20> gui_show
@genus:root: 21> innovus

Cadence Innovus(TM) Implementation System.
Copyright 2021 Cadence Design Systems, Inc. All rights reserved worldwide.

Version:	v21.15-s110_1, built Fri Sep 23 13:08:12 PDT 2022
Options:	
Date:		Sat May  9 11:08:48 2026
Host:		Cadence41 (x86_64 w/Linux 4.18.0-425.3.1.el8.x86_64) (12cores*20cpus*12th Gen Intel(R) Core(TM) i7-12700 25600KB)
OS:		Red Hat Enterprise Linux release 8.7 (Ootpa)

License:
		[11:08:48.389041] Configured Lic search path (21.01-s002): 5280@CADENCESERVER

		invs	Innovus Implementation System	21.1	checkout succeeded
		8 CPU jobs allowed with the current license(s). Use set_multi_cpu_usage to set your required CPU count.


Create and set the environment variable TMPDIR to /tmp/genus_temp_26972_Cadence41_nieece_c8yQdY/innovus_temp_27825_Cadence41_nieece_yRQWnt.

The soft stacksize limit is either up to the hard limit or larger than 0.2% of RAM. No change is needed.

**INFO:  MMMC transition support version v31-84 

[INFO] Loading PVS 22.20 fill procedures
@innovus 1> ### Start verbose source output (echo_comments mode) for 'Default.view' ...
# Version:1.0 MMMC View Definition File
# Do Not Remove Above Line
@create_library_set -name max_timing -timing {../../../install/FOUNDRY/digital/90nm/dig/lib/slow.lib}
@create_library_set -name min_timing -timing {../../../install/FOUNDRY/digital/90nm/dig/lib/slow.lib ../../../install/FOUNDRY/digital/90nm/dig/lib/fast.lib}
@create_constraint_mode -name constraint -sdc_files {smart_bgr_sdc.sdc}
@create_delay_corner -name wc_delay -library_set {max_timing}
@create_delay_corner -name bc_delay -library_set {min_timing}
@create_analysis_view -name wc_analysis -constraint_mode {constraint} -delay_corner {wc_delay}
@create_analysis_view -name bc_analysis -constraint_mode {constraint} -delay_corner {bc_delay}
@set_analysis_view -setup {wc_analysis} -hold {bc_analysis}
### End verbose source output for 'Default.view'.
#% Begin Load MMMC data ... (date=05/09 11:12:36, mem=1021.8M)
### Start verbose source output (echo_comments mode) for 'Default.view' ...
# Version:1.0 MMMC View Definition File
# Do Not Remove Above Line
@create_library_set -name max_timing -timing {../../../install/FOUNDRY/digital/90nm/dig/lib/slow.lib}
@create_library_set -name min_timing -timing {../../../install/FOUNDRY/digital/90nm/dig/lib/slow.lib ../../../install/FOUNDRY/digital/90nm/dig/lib/fast.lib}
@create_constraint_mode -name constraint -sdc_files {smart_bgr_sdc.sdc}
@create_delay_corner -name wc_delay -library_set {max_timing}
@create_delay_corner -name bc_delay -library_set {min_timing}
@create_analysis_view -name wc_analysis -constraint_mode {constraint} -delay_corner {wc_delay}
@create_analysis_view -name bc_analysis -constraint_mode {constraint} -delay_corner {bc_delay}
@set_analysis_view -setup {wc_analysis} -hold {bc_analysis}
### End verbose source output for 'Default.view'.
#% End Load MMMC data ... (date=05/09 11:12:36, total cpu=0:00:00.0, real=0:00:00.0, peak res=1022.9M, current mem=1022.9M)

Loading LEF file ../../../install/FOUNDRY/digital/90nm/dig/lef/gsclib090_translated.lef ...
**WARN: (IMPLF-105):	The layer 'Oxide' specified in SAMENET spacing
rule is neither a routing layer nor a cut layer. The rule is ignored.
**WARN: (IMPLF-105):	The layer 'Poly' specified in SAMENET spacing
rule is neither a routing layer nor a cut layer. The rule is ignored.
Set DBUPerIGU to M2 pitch 580.
**WARN: (IMPLF-200):	Pin 'A' in macro 'ANTENNA' has no ANTENNAGATEAREA value defined. The library data is incomplete and some process antenna rules will not be checked correctly.
Type 'man IMPLF-200' for more detail.

##  Check design process and node:  
##  Both design process and tech node are not set.

Loading view definition file from Default.view
Reading max_timing timing library '/home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib' ...
Read 479 cells in library 'slow' 
Reading min_timing timing library '/home/install/FOUNDRY/digital/90nm/dig/lib/fast.lib' ...
Read 479 cells in library 'fast' 
*** End library_loading (cpu=0.01min, real=0.02min, mem=31.0M, fe_cpu=0.48min, fe_real=3.82min, fe_mem=997.2M) ***
#% Begin Load netlist data ... (date=05/09 11:12:37, mem=1044.4M)
*** Begin netlist parsing (mem=997.2M) ***
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XOR3XL' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XOR3XL' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XOR3X1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XOR3X1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XOR2XL' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XOR2XL' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XOR2X4' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XOR2X4' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XOR2X2' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XOR2X2' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XOR2X1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XOR2X1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XNOR3XL' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XNOR3XL' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XNOR3X1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XNOR3X1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XNOR2XL' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XNOR2XL' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VSS' of cell 'XNOR2X4' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):	Pin 'VDD' of cell 'XNOR2X4' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (EMS-27):	Message (IMPVL-159) has exceeded the current message display limit of 20.
To increase the message display limit, refer to the product command reference manual.
Created 479 new cells from 2 timing libraries.
Reading netlist ...
Backslashed names will retain backslash and a trailing blank character.
Reading verilog netlist 'smart_bgr_netlist.v'

*** Memory Usage v#1 (Current mem = 997.219M, initial mem = 481.871M) ***
*** End netlist parsing (cpu=0:00:00.0, real=0:00:00.0, mem=997.2M) ***
#% End Load netlist data ... (date=05/09 11:12:37, total cpu=0:00:00.0, real=0:00:00.0, peak res=1058.5M, current mem=1058.5M)
Top level cell is smart_bgr.
Hooked 958 DB cells to tlib cells.
Starting recursive module instantiation check.
No recursion found.
Building hierarchical netlist for Cell smart_bgr ...
*** Netlist is unique.
** info: there are 967 modules.
** info: there are 107 stdCell insts.
set_db edit_wire_use_fix_via {0}
@innovus 2> 
*** Memory Usage v#1 (Current mem = 1059.633M, initial mem = 481.871M) ***
**WARN: (IMPFP-3961):	The techSite 'pad' has no related standard cells in the LEF/OA library. The calculations for this site type cannot be made unless standard cell models of this type exist in the LEF/OA library. Ignore this warning if the SITE is not used by the library. Alternatively, remove the SITE definition for the LEF/OA library to avoid this message.
Type 'man IMPFP-3961' for more detail.
**WARN: (IMPFP-3961):	The techSite 'corner' has no related standard cells in the LEF/OA library. The calculations for this site type cannot be made unless standard cell models of this type exist in the LEF/OA library. Ignore this warning if the SITE is not used by the library. Alternatively, remove the SITE definition for the LEF/OA library to avoid this message.
Type 'man IMPFP-3961' for more detail.
Horizontal Layer M1 offset = 290 (derived)
Vertical Layer M2 offset = 290 (derived)
Start create_tracks
Generated pitch 0.29 in Metal8 is different from 0.87 defined in technology file in unpreferred direction.
Extraction setup Started 
Initializing multi-corner RC extraction with 1 active RC Corners ...
**WARN: (IMPEXT-2773):	The via resistance between layers M0 and M1 could not be determined from the LEF technology file because the via resistance specification is missing. A default of 4 Ohms will be used as via resistance between these layers.
Type 'man IMPEXT-2773' for more detail.
**WARN: (IMPEXT-2776):	The via resistance between layers M1 and M2 is not defined in the capacitance table file. The via resistance of 1.4 Ohms defined in the LEF technology file will be used as via resistance between these layers.
Type 'man IMPEXT-2776' for more detail.
**WARN: (IMPEXT-2776):	The via resistance between layers M2 and M3 is not defined in the capacitance table file. The via resistance of 1.4 Ohms defined in the LEF technology file will be used as via resistance between these layers.
Type 'man IMPEXT-2776' for more detail.
**WARN: (IMPEXT-2776):	The via resistance between layers M3 and M4 is not defined in the capacitance table file. The via resistance of 1.4 Ohms defined in the LEF technology file will be used as via resistance between these layers.
Type 'man IMPEXT-2776' for more detail.
**WARN: (IMPEXT-2776):	The via resistance between layers M4 and M5 is not defined in the capacitance table file. The via resistance of 1.4 Ohms defined in the LEF technology file will be used as via resistance between these layers.
Type 'man IMPEXT-2776' for more detail.
**WARN: (IMPEXT-2776):	The via resistance between layers M5 and M6 is not defined in the capacitance table file. The via resistance of 1.4 Ohms defined in the LEF technology file will be used as via resistance between these layers.
Type 'man IMPEXT-2776' for more detail.
**WARN: (IMPEXT-2776):	The via resistance between layers M6 and M7 is not defined in the capacitance table file. The via resistance of 1.4 Ohms defined in the LEF technology file will be used as via resistance between these layers.
Type 'man IMPEXT-2776' for more detail.
**WARN: (IMPEXT-2776):	The via resistance between layers M7 and M8 is not defined in the capacitance table file. The via resistance of 0.35 Ohms defined in the LEF technology file will be used as via resistance between these layers.
Type 'man IMPEXT-2776' for more detail.
**WARN: (IMPEXT-2776):	The via resistance between layers M8 and M9 is not defined in the capacitance table file. The via resistance of 0.35 Ohms defined in the LEF technology file will be used as via resistance between these layers.
Type 'man IMPEXT-2776' for more detail.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M1 is not defined in the cap table. Therefore, the LEF value 0.08 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M2 is not defined in the cap table. Therefore, the LEF value 0.06 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M3 is not defined in the cap table. Therefore, the LEF value 0.06 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M4 is not defined in the cap table. Therefore, the LEF value 0.06 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M5 is not defined in the cap table. Therefore, the LEF value 0.06 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M6 is not defined in the cap table. Therefore, the LEF value 0.06 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M7 is not defined in the cap table. Therefore, the LEF value 0.06 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M8 is not defined in the cap table. Therefore, the LEF value 0.02 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
**WARN: (IMPEXT-2766):	The sheet resistance for layer M9 is not defined in the cap table. Therefore, the LEF value 0.02 will be used instead. To avoid this message, update the relevant cap table to include the sheet resistance for the specified layer and read it back in.
Summary of Active RC-Corners : 
 
 Analysis View: wc_analysis
    RC-Corner Name        : default_rc_corner
    RC-Corner Index       : 0
    RC-Corner Temperature : 25 Celsius
    RC-Corner Cap Table   : ''
    RC-Corner PreRoute Res Factor         : 1
    RC-Corner PreRoute Cap Factor         : 1
    RC-Corner PostRoute Res Factor        : 1 {1 1 1}
    RC-Corner PostRoute Cap Factor        : 1 {1 1 1}
    RC-Corner PostRoute XCap Factor       : 1 {1 1 1}
    RC-Corner PreRoute Clock Res Factor   : 1	[Derived from Cap Table]
    RC-Corner PreRoute Clock Cap Factor   : 1	[Derived from Cap Table]
    RC-Corner PostRoute Clock Cap Factor  : 1 {1 1 1} 	[Derived from postRoute_cap (effortLevel low)]
    RC-Corner PostRoute Clock Res Factor  : 1 {1 1 1} 	[Derived from postRoute_res (effortLevel low)]
    RC-Corner PostRoute Clock coupling capacitance Factor : 1 {1 1 1} 
 
 Analysis View: bc_analysis
    RC-Corner Name        : default_rc_corner
    RC-Corner Index       : 0
    RC-Corner Temperature : 25 Celsius
    RC-Corner Cap Table   : ''
    RC-Corner PreRoute Res Factor         : 1
    RC-Corner PreRoute Cap Factor         : 1
    RC-Corner PostRoute Res Factor        : 1 {1 1 1}
    RC-Corner PostRoute Cap Factor        : 1 {1 1 1}
    RC-Corner PostRoute XCap Factor       : 1 {1 1 1}
    RC-Corner PreRoute Clock Res Factor   : 1	[Derived from Cap Table]
    RC-Corner PreRoute Clock Cap Factor   : 1	[Derived from Cap Table]
    RC-Corner PostRoute Clock Cap Factor  : 1 {1 1 1} 	[Derived from postRoute_cap (effortLevel low)]
    RC-Corner PostRoute Clock Res Factor  : 1 {1 1 1} 	[Derived from postRoute_res (effortLevel low)]
    RC-Corner PostRoute Clock coupling capacitance Factor : 1 {1 1 1} 
Updating RC grid for preRoute extraction ...
Initializing multi-corner resistance tables ...
*Info: initialize multi-corner CTS.
Reading timing constraints file 'smart_bgr_sdc.sdc' ...
Current (total cpu=0:00:29.4, real=0:03:49, peak res=1361.0M, current mem=1361.0M)
**WARN: (TCLCMD-1461):	Skipped unsupported command: set_units (File smart_bgr_sdc.sdc, Line 9).

**WARN: (TCLCMD-1461):	Skipped unsupported command: set_units (File smart_bgr_sdc.sdc, Line 10).

smart_bgr
INFO (CTE): Reading of timing constraints file smart_bgr_sdc.sdc completed, with 2 WARNING
Ending "Constraint file reading stats" (total cpu=0:00:00.0, real=0:00:00.0, peak res=1371.5M, current mem=1371.5M)
Current (total cpu=0:00:29.4, real=0:03:49, peak res=1371.5M, current mem=1371.5M)
Total number of combinational cells: 317
Total number of sequential cells: 152
Total number of tristate cells: 10
Total number of level shifter cells: 0
Total number of power gating cells: 0
Total number of isolation cells: 0
Total number of power switch cells: 0
Total number of pulse generator cells: 0
Total number of always on buffers: 0
Total number of retention cells: 0
List of usable buffers: BUFX2 BUFX12 BUFX16 BUFX20 CLKBUFX2 BUFX3 BUFX4 BUFX6 BUFX8 CLKBUFX12 CLKBUFX16 CLKBUFX20 CLKBUFX3 CLKBUFX4 CLKBUFX6 CLKBUFX8
Total number of usable buffers: 16
List of unusable buffers:
Total number of unusable buffers: 0
List of usable inverters: CLKINVX1 CLKINVX2 CLKINVX12 CLKINVX16 CLKINVX20 CLKINVX3 CLKINVX4 CLKINVX6 CLKINVX8 INVX1 INVX2 INVX12 INVX16 INVX20 INVXL INVX3 INVX4 INVX6 INVX8
Total number of usable inverters: 19
List of unusable inverters:
Total number of unusable inverters: 0
List of identified usable delay cells: DLY1X1 DLY1X4 DLY2X1 DLY2X4 DLY3X1 DLY3X4 DLY4X1 DLY4X4
Total number of identified usable delay cells: 8
List of identified unusable delay cells:
Total number of identified unusable delay cells: 0

*** Summary of all messages that are not suppressed in this session:
Severity  ID               Count  Summary                                  
WARNING   IMPLF-200            1  Pin '%s' in macro '%s' has no ANTENNAGAT...
WARNING   IMPLF-105            2  The layer '%s' specified in SAMENET spac...
WARNING   IMPFP-3961           2  The techSite '%s' has no related standar...
WARNING   IMPEXT-2766          9  The sheet resistance for layer %s is not...
WARNING   IMPEXT-2773          1  The via resistance between layers %s and...
WARNING   IMPEXT-2776          8  The via resistance between layers %s and...
WARNING   IMPVL-159          958  Pin '%s' of cell '%s' is defined in LEF ...
WARNING   TCLCMD-1461          2  Skipped unsupported command: %s          
*** Message Summary: 983 warning(s), 0 error(s)

Adjusting coreMargin left    to finFet grid (PlacementGrid) : after adjusting :5.22
Adjusting coreMargin bottom  to finFet grid (PlacementGrid) : after adjusting :5.22
Adjusting coreMargin right   to finFet grid (PlacementGrid) : after adjusting :5.22
Adjusting coreMargin top     to finFet grid (PlacementGrid) : after adjusting :5.22
Adjusting core size to PlacementGrid : width :40.31 height : 36.54
**WARN: (IMPFP-3961):	The techSite 'pad' has no related standard cells in the LEF/OA library. The calculations for this site type cannot be made unless standard cell models of this type exist in the LEF/OA library. Ignore this warning if the SITE is not used by the library. Alternatively, remove the SITE definition for the LEF/OA library to avoid this message.
Type 'man IMPFP-3961' for more detail.
**WARN: (IMPFP-3961):	The techSite 'corner' has no related standard cells in the LEF/OA library. The calculations for this site type cannot be made unless standard cell models of this type exist in the LEF/OA library. Ignore this warning if the SITE is not used by the library. Alternatively, remove the SITE definition for the LEF/OA library to avoid this message.
Type 'man IMPFP-3961' for more detail.
Horizontal Layer M1 offset = 290 (derived)
Vertical Layer M2 offset = 290 (derived)
Start create_tracks
Generated pitch 0.29 in Metal8 is different from 0.87 defined in technology file in unpreferred direction.
**WARN: (IMPFP-325):	Floorplan of the design is resized. All current create_floorplan objects are automatically derived based on specified new create_floorplan. This may change blocks, fixed standard cells, existing routes and blockages.
@innovus 2> The ring targets are set to core/block ring wires.
add_rings command will consider rows while creating rings.
add_rings command will disallow rings to go over rows.
add_rings command will ignore shorts while creating rings.


viaInitial starts at Sat May  9 11:13:55 2026
viaInitial ends at Sat May  9 11:13:55 2026
Loading cell geometries (cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1489.5M)
Ring generation is complete.
vias are now being generated.
add_rings created 8 wires.
ViaGen created 8 vias, deleted 0 via to avoid violation.
+--------+----------------+----------------+
|  Layer |     Created    |     Deleted    |
+--------+----------------+----------------+
| Metal8 |        4       |       NA       |
|  Via8  |        8       |        0       |
| Metal9 |        4       |       NA       |
+--------+----------------+----------------+
@innovus 2> add_stripes will allow jog to connect padcore ring and block ring.

Stripes will stop at the boundary of the specified area.
When breaking rings, the power planner will consider the existence of blocks.
Stripes will not extend to closest target.
The power planner will set stripe antenna targets to none (no trimming allowed).
Stripes will not be created over regions without power planning wires.
The entire stripe set will break at the domain if one of the nets is not in the domain.
add_stripes will break automatically at non-default domains when generating global stripes over the core area or default domain.
Offset for stripe breaking is set to 0.

Initialize fgc environment(mem: 1492.9M) ...  fail and won't use fgc to check drc(cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1492.9M)
Loading cell geometries (cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1492.9M)
Loading wires (cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1492.9M)
Loading via instances (cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1492.9M)
Starting stripe generation ...
Non-Default Mode Option Settings :
  NONE
Stripe generation is complete.
vias are now being generated.
add_stripes created 8 wires.
ViaGen created 16 vias, deleted 0 via to avoid violation.
+--------+----------------+----------------+
|  Layer |     Created    |     Deleted    |
+--------+----------------+----------------+
|  Via8  |       16       |        0       |
| Metal9 |        8       |       NA       |
+--------+----------------+----------------+
@innovus 2> add_stripes will allow jog to connect padcore ring and block ring.

Stripes will stop at the boundary of the specified area.
When breaking rings, the power planner will consider the existence of blocks.
Stripes will not extend to closest target.
The power planner will set stripe antenna targets to none (no trimming allowed).
Stripes will not be created over regions without power planning wires.
The entire stripe set will break at the domain if one of the nets is not in the domain.
add_stripes will break automatically at non-default domains when generating global stripes over the core area or default domain.
Offset for stripe breaking is set to 0.

Initialize fgc environment(mem: 1492.9M) ...  fail and won't use fgc to check drc(cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1492.9M)
Loading cell geometries (cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1492.9M)
Loading wires (cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1492.9M)
Loading via instances (cpu: 0:00:00.0, real: 0:00:00.0, peak mem: 1492.9M)
Starting stripe generation ...
Non-Default Mode Option Settings :
  NONE
Stripe generation is complete.
vias are now being generated.
add_stripes created 8 wires.
ViaGen created 48 vias, deleted 0 via to avoid violation.
+--------+----------------+----------------+
|  Layer |     Created    |     Deleted    |
+--------+----------------+----------------+
| Metal8 |        8       |       NA       |
|  Via8  |       48       |        0       |
+--------+----------------+----------------+
@innovus 2> *** placeDesign #1 [begin] : totSession cpu/real = 0:00:39.6/0:06:04.4 (0.1), mem = 1492.9M
**ERROR: (IMPSP-9099):	Scan chains exist in this design but are not defined for 11.76% flops. Placement and timing QoR can be severely impacted in this case!
It is highly recommend to define scan chains either through input scan def (preferred) or create_scan_chain.
*** Starting place_design default flow ***
*** Start delete_buffer_trees ***
Info: Detect buffers to remove automatically.
Analyzing netlist ...
Updating netlist

*summary: 0 instances (buffers/inverters) removed
*** Finish delete_buffer_trees (0:00:00.1) ***
**INFO: Enable pre-place timing setting for timing analysis
Set Using Default Delay Limit as 101.
**WARN: (IMPDC-1629):	The default delay limit was set to 101. This is less than the default of 1000 and may result in inaccurate delay calculation for nets with a fanout higher than the setting.  If needed, the default delay limit may be adjusted by running the command 'set delaycal_use_default_delay_limit'.
Set Default Net Delay as 0 ps.
Set Default Net Load as 0 pF. 
Set Default Input Pin Transition as 1 ps.
**INFO: Analyzing IO path groups for slack adjustment
Effort level <high> specified for reg2reg_tmp.27825 path_group
AAE_INFO: opIsDesignInPostRouteState() is 0
AAE DB initialization (MEM=1615.74 CPU=0:00:00.0 REAL=0:00:00.0) 
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1618.75)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1797.36 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=1797.36 CPU=0:00:00.1 REAL=0:00:00.0)
**INFO: Disable pre-place timing setting for timing analysis
Set Using Default Delay Limit as 1000.
Set Default Net Delay as 1000 ps.
Set Default Input Pin Transition as 0.1 ps.
Set Default Net Load as 0.5 pF. 
**INFO: Pre-place timing setting for timing analysis already disabled
Deleted 0 physical inst  (cell - / prefix -).
INFO: #ExclusiveGroups=0
INFO: There are no Exclusive Groups.
Extracting standard cell pins and blockage ...... 
Pin and blockage extraction finished
Extracting macro/IO cell pins and blockage ...... 
Pin and blockage extraction finished
*** Starting "NanoPlace(TM) placement v#6 (mem=1779.8M)" ...
*** Build Buffered Sizing Timing Model
(cpu=0:00:00.8 mem=1779.8M) ***
*** Build Virtual Sizing Timing Model
(cpu=0:00:00.9 mem=1779.8M) ***
No user-set net weight.
Net fanout histogram:
2		: 51 (44.3%) nets
3		: 25 (21.7%) nets
4     -	14	: 37 (32.2%) nets
15    -	39	: 2 (1.7%) nets
40    -	79	: 0 (0.0%) nets
80    -	159	: 0 (0.0%) nets
160   -	319	: 0 (0.0%) nets
320   -	639	: 0 (0.0%) nets
640   -	1279	: 0 (0.0%) nets
1280  -	2559	: 0 (0.0%) nets
2560  -	5119	: 0 (0.0%) nets
5120+		: 0 (0.0%) nets
Options: timingDriven clkGateAware ignoreScan pinGuide congEffort=auto gpeffort=medium 
**WARN: (IMPSP-9042):	Scan chains were not defined, -place_global_ignore_scan option will be ignored.
Define the scan chains before using this option.
Type 'man IMPSP-9042' for more detail.
#std cell=107 (0 fixed + 107 movable) #buf cell=0 #inv cell=15 #block=0 (0 floating + 0 preplaced)
#ioInst=0 #net=115 #term=416 #term/net=3.62, #fixedIo=0, #floatIo=0, #fixedPin=0, #floatPin=18
stdCell: 107 single + 0 double + 0 multi
Total standard cell length = 0.2810 (mm), area = 0.0007 (mm^2)
Average module density = 0.498.
Density for the design = 0.498.
       = stdcell_area 969 sites (733 um^2) / alloc_area 1946 sites (1473 um^2).
Pin Density = 0.2138.
            = total # of pins 416 / total area 1946.
=== lastAutoLevel = 5 
Clock gating cells determined by native netlist tracing.
Iteration  1: Total net bbox = 7.021e-13 (6.73e-13 2.91e-14)
              Est.  stn bbox = 7.389e-13 (7.07e-13 3.17e-14)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1803.0M
Iteration  2: Total net bbox = 7.021e-13 (6.73e-13 2.91e-14)
              Est.  stn bbox = 7.389e-13 (7.07e-13 3.17e-14)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1803.0M
Iteration  3: Total net bbox = 5.639e-01 (3.17e-01 2.47e-01)
              Est.  stn bbox = 6.329e-01 (3.57e-01 2.76e-01)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1804.4M
Active setup views:
    wc_analysis
Iteration  4: Total net bbox = 1.011e+03 (5.24e+02 4.87e+02)
              Est.  stn bbox = 1.163e+03 (6.07e+02 5.56e+02)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1804.4M
Iteration  5: Total net bbox = 1.256e+03 (6.09e+02 6.47e+02)
              Est.  stn bbox = 1.442e+03 (7.00e+02 7.43e+02)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1804.4M
Iteration  6: Total net bbox = 1.498e+03 (7.50e+02 7.48e+02)
              Est.  stn bbox = 1.723e+03 (8.55e+02 8.68e+02)
              cpu = 0:00:00.1 real = 0:00:01.0 mem = 1804.4M
*** cost = 1.498e+03 (7.50e+02 7.48e+02) (cpu for global=0:00:00.1) real=0:00:01.0***
Info: 0 clock gating cells identified, 0 (on average) moved 0/1
Solver runtime cpu: 0:00:00.0 real: 0:00:00.0
Core Placement runtime cpu: 0:00:00.0 real: 0:00:01.0
**WARN: (IMPSP-9025):	No scan chain specified/traced.
Type 'man IMPSP-9025' for more detail.
*** Starting place_detail (0:00:41.5 mem=1804.4M) ***
Total net bbox length = 1.500e+03 (7.495e+02 7.503e+02) (ext = 1.733e+02)
Move report: Detail placement moves 107 insts, mean move: 1.75 um, max move: 5.02 um 
	Max move on inst (g2195): (38.77, 37.11) --> (41.76, 39.15)
	Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 1806.4MB
Summary Report:
Instances move: 107 (out of 107 movable)
Instances flipped: 0
Mean displacement: 1.75 um
Max displacement: 5.02 um (Instance: g2195) (38.7725, 37.1145) -> (41.76, 39.15)
	Length: 3 sites, height: 1 rows, site name: gsclib090site, cell type: INVXL
Total net bbox length = 1.564e+03 (7.635e+02 8.001e+02) (ext = 1.680e+02)
Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 1806.4MB
*** Finished place_detail (0:00:41.5 mem=1806.4M) ***
*** End of Placement (cpu=0:00:01.1, real=0:00:02.0, mem=1806.4M) ***
default core: bins with density > 0.750 =  0.00 % ( 0 / 4 )
Density distribution unevenness ratio = 2.271%
*** Free Virtual Timing Model ...(mem=1806.4M)
Starting IO pin assignment...
The design is not routed. Using placement based method for pin assignment.
Completed IO pin assignment.
UM:   flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                                                   final
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                                                   global_place
**INFO: Enable pre-place timing setting for timing analysis
Set Using Default Delay Limit as 101.
**WARN: (IMPDC-1629):	The default delay limit was set to 101. This is less than the default of 1000 and may result in inaccurate delay calculation for nets with a fanout higher than the setting.  If needed, the default delay limit may be adjusted by running the command 'set delaycal_use_default_delay_limit'.
Set Default Net Delay as 0 ps.
Set Default Net Load as 0 pF. 
**INFO: Analyzing IO path groups for slack adjustment
Effort level <high> specified for reg2reg_tmp.27825 path_group
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1796.87)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1856.08 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=1856.08 CPU=0:00:00.0 REAL=0:00:00.0)
**INFO: Disable pre-place timing setting for timing analysis
Set Using Default Delay Limit as 1000.
Set Default Net Delay as 1000 ps.
Set Default Net Load as 0.5 pF. 
Info: Disable timing driven in postCTS congRepair.

Starting congRepair ...
[NR-eGR] Num Prerouted Nets = 0  Num Prerouted Wires = 0
[NR-eGR] Read 115 nets ( ignored 0 )
[NR-eGR] There are 1 clock nets ( 0 with NDR ).
[NR-eGR] Layer group 1: route 115 net(s) in layer range [2, 9]
[NR-eGR] Early Global Route overflow of layer group 1: 0.00% H + 0.00% V. EstWL: 1.774800e+03um
[NR-eGR] Overflow after Early Global Route 0.00% H + 0.00% V
Early Global Route congestion estimation runtime: 0.35 seconds, mem = 1848.6M
Local HotSpot Analysis: normalized max congestion hotspot area = 0.00, normalized total congestion hotspot area = 0.00 (area is in unit of 4 std-cell row bins)
Skipped repairing congestion.
[NR-eGR]                 Length (um)  Vias 
[NR-eGR] ----------------------------------
[NR-eGR]  Metal1  (1H)             0   398 
[NR-eGR]  Metal2  (2V)           912   569 
[NR-eGR]  Metal3  (3H)           874    27 
[NR-eGR]  Metal4  (4V)            83     0 
[NR-eGR]  Metal5  (5H)             0     0 
[NR-eGR]  Metal6  (6V)             0     0 
[NR-eGR]  Metal7  (7H)             0     0 
[NR-eGR]  Metal8  (8V)             0     0 
[NR-eGR]  Metal9  (9H)             0     0 
[NR-eGR] ----------------------------------
[NR-eGR]          Total         1870   994 
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Total half perimeter of net bounding box: 1555um
[NR-eGR] Total length: 1870um, number of vias: 994
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Total eGR-routed clock nets wire length: 133um, number of vias: 47
[NR-eGR] --------------------------------------------------------------------------
Early Global Route wiring runtime: 0.00 seconds, mem = 1848.6M
Tdgp not successfully inited but do clear! skip clearing
End of congRepair (cpu=0:00:00.0, real=0:00:01.0)
*** Finishing place_design default flow ***
**ERROR: (IMPSP-9099):	Scan chains exist in this design but are not defined for 11.76% flops. Placement and timing QoR can be severely impacted in this case!
It is highly recommend to define scan chains either through input scan def (preferred) or create_scan_chain.
***** Total cpu  0:0:2
***** Total real time  0:0:4
**place_design ... cpu = 0: 0: 2, real = 0: 0: 4, mem = 1784.6M **
Tdgp not successfully inited but do clear! skip clearing

*** Summary of all messages that are not suppressed in this session:
Severity  ID               Count  Summary                                  
WARNING   IMPDC-1629           2  The default delay limit was set to %d. T...
WARNING   IMPSP-9025           1  No scan chain specified/traced.          
WARNING   IMPSP-9042           1  Scan chains were not defined, -place_glo...
ERROR     IMPSP-9099           2  Scan chains exist in this design but are...
*** Message Summary: 4 warning(s), 2 error(s)

      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                                                   final
UM: Running design category ...
------------------------------------------------------------
	Current design flip-flop statistics

Single-Bit FF Count          :           17
Multi-Bit FF Count           :            0
Total Bit Count              :           17
Total FF Count               :           17
Bits Per Flop                :        1.000
Total Clock Pin Cap(FF)      :       27.774
Multibit Conversion Ratio(%) :         0.00
------------------------------------------------------------
------------------------------------------------------------
            Multi-bit cell usage statistics

------------------------------------------------------------
============================================================
Sequential Multibit cells usage statistics
------------------------------------------------------------
            Not Merged-bits         Merged-bits     Multibit Conversion %     Bits Per Flop
------------------------------------------------------------
-FlipFlops               17                    0        0.00                    1.00
------------------------------------------------------------

------------------------------------------------------------
Seq_Mbit libcell              Bitwidth        Count
------------------------------------------------------------
Total 0
============================================================
------------------------------------------------------------
Category            Num of Insts Rejected     Reasons
------------------------------------------------------------
------------------------------------------------------------
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:          41.75            369                                      place_design
*** placeDesign #1 [finish] : cpu/real = 0:00:02.1/0:00:03.6 (0.6), totSession cpu/real = 0:00:41.7/0:06:08.0 (0.1), mem = 1788.6M
@innovus 2> AAE DB initialization (MEM=1763.35 CPU=0:00:00.0 REAL=0:00:00.0) 
*** time_design #1 [begin] : totSession cpu/real = 0:00:50.4/0:08:12.6 (0.1), mem = 1763.3M
Setting timing_disable_library_data_to_data_checks to 'true'.
Setting timing_disable_user_data_to_data_checks to 'true'.
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1757.3M)
Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'pre_route' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
pre_route RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
RCMode: PreRoute
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
PreRoute extraction is honoring NDR/Shielding/ExtraSpace for clock nets.
Updating RC grid for preRoute extraction ...
Initializing multi-corner resistance tables ...
PreRoute RC Extraction DONE (CPU Time: 0:00:00.0  Real Time: 0:00:00.0  MEM: 1757.348M)
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1768.9)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1864.73 CPU=0:00:00.0 REAL=0:00:01.0)
End delay calculation (fullDC). (MEM=1864.73 CPU=0:00:00.0 REAL=0:00:01.0)
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:01.0 totSessionCpu=0:00:50.5 mem=1856.7M)

------------------------------------------------------------------
         time_design Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):| -0.480  | -0.480  | -0.276  |
|           TNS (ns):| -2.443  | -2.443  | -0.804  |
|    Violating Paths:|    8    |    8    |    6    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      1 (1)       |   -0.006   |      1 (1)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.794%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
Reported timing to dir timingReports
Total CPU time: 0.21 sec
Total Real time: 1.0 sec
Total Memory Usage: 1817.910156 Mbytes
*** time_design #1 [finish] : cpu/real = 0:00:00.2/0:00:01.0 (0.2), totSession cpu/real = 0:00:50.6/0:08:13.6 (0.1), mem = 1817.9M
@innovus 2> *** time_design #2 [begin] : totSession cpu/real = 0:00:51.7/0:08:30.2 (0.1), mem = 1817.9M
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1795.4M)
Starting delay calculation for Hold views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1805.44)
*** Calculating scaling factor for min_timing libraries using the default operating condition of each library.
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1864.65 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=1864.65 CPU=0:00:00.0 REAL=0:00:00.0)
Turning on fast DC mode.
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:00.0 totSessionCpu=0:00:51.8 mem=1864.7M)

------------------------------------------------------------------
         time_design Summary
------------------------------------------------------------------

Hold views included:
 bc_analysis 

+--------------------+---------+---------+---------+
|     Hold mode      |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.006  |  0.305  |  0.006  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

Density: 49.794%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
Reported timing to dir timingReports
Total CPU time: 0.17 sec
Total Real time: 0.0 sec
Total Memory Usage: 1797.160156 Mbytes
*** time_design #2 [finish] : cpu/real = 0:00:00.2/0:00:00.2 (1.0), totSession cpu/real = 0:00:51.9/0:08:30.3 (0.1), mem = 1797.2M
@innovus 2> Executing: place_opt_design -opt
**INFO: User settings:
delaycal_default_net_delay                                1000ps
delaycal_default_net_load                                 0.5pf
delaycal_enable_high_fanout                               true
delaycal_ignore_net_load                                  false
delaycal_input_transition_delay                           0.1ps
delaycal_socv_accuracy_mode                               low
delaycal_use_default_delay_limit                          1000
setAnalysisMode -cts                                      postCTS
setAnalysisMode -virtualIPO                               false
setDelayCalMode -engine                                   aae
extract_rc_engine                                         pre_route
opt_drv_fix_max_cap                                       true
opt_drv_fix_max_tran                                      true
opt_fix_fanout_load                                       false
opt_useful_skew_max_allowed_delay                         1.0
opt_useful_skew_no_boundary                               false
place_design_floorplan_mode                               false
place_detail_check_route                                  false
place_detail_preserve_routing                             true
place_detail_remove_affected_routing                      false
place_detail_swap_eeq_cells                               false
place_global_clock_gate_aware                             true
place_global_cong_effort                                  auto
place_global_ignore_scan                                  true
place_global_ignore_spare                                 false
place_global_module_aware_spare                           false
place_global_place_io_pins                                true
place_global_reorder_scan                                 true
setPlaceMode -powerDriven                                 false
setPlaceMode -timingDriven                                true
route_early_global_honor_partition_pin_guide              true
route_early_global_honor_power_domain                     false
getAnalysisMode -cts                                      postCTS
getAnalysisMode -virtualIPO                               false
getDelayCalMode -engine                                   aae
getPlaceMode -powerDriven                                 false
getPlaceMode -timingDriven                                true
get_power_analysis_mode -report_power_quiet               false
getNanoRouteMode -timingEngine                            {}
getAnalysisMode -cts                                      postCTS
getAnalysisMode -virtualIPO                               false
*** place_opt_design #1 [begin] : totSession cpu/real = 0:00:58.5/0:09:02.8 (0.1), mem = 1804.0M
No user sequential activity specified, applying default sequential activity of "0.2" for Dynamic Power reporting.
'set_default_switching_activity' finished successfully.
*** Starting GigaPlace ***
#optDebug: fT-E <X 2 3 1 0>
*** GlobalPlace #1 [begin] (place_opt_design #1) : totSession cpu/real = 0:00:58.5/0:09:02.9 (0.1), mem = 1797.0M
*** GlobalPlace #1 [finish] (place_opt_design #1) : cpu/real = 0:00:00.0/0:00:00.0 (0.0), totSession cpu/real = 0:00:58.5/0:09:02.9 (0.1), mem = 1797.0M
Enable CTE adjustment.
**opt_design ... cpu = 0:00:00, real = 0:00:00, mem = 1747.3M, totSessionCpu=0:00:59 **
GigaOpt running with 1 threads.
*** InitOpt #1 [begin] (place_opt_design #1) : totSession cpu/real = 0:00:58.5/0:09:02.9 (0.1), mem = 1797.0M
**INFO: set_db design_flow_effort standard -> setting 'set_db opt_all_end_points true' for the duration of this command.
**opt_design ... cpu = 0:00:00, real = 0:00:00, mem = 1754.8M, totSessionCpu=0:00:59 **
*** opt_design -pre_cts ***
DRC Margin: user margin 0.0; extra margin 0.2
Setup Target Slack: user slack 0; extra slack 0.0
Hold Target Slack: user slack 0
Multi-VT timing optimization disabled based on library information.
[NR-eGR] Started Early Global Route kernel ( Curr Mem: 1802.97 MB )
[NR-eGR] Num Prerouted Nets = 0  Num Prerouted Wires = 0
[NR-eGR] Read 115 nets ( ignored 0 )
[NR-eGR] There are 1 clock nets ( 0 with NDR ).
[NR-eGR] Layer group 1: route 115 net(s) in layer range [2, 9]
[NR-eGR] Early Global Route overflow of layer group 1: 0.00% H + 0.00% V. EstWL: 1.787850e+03um
[NR-eGR] Overflow after Early Global Route 0.00% H + 0.00% V
[NR-eGR]                 Length (um)  Vias 
[NR-eGR] ----------------------------------
[NR-eGR]  Metal1  (1H)             0   398 
[NR-eGR]  Metal2  (2V)           897   582 
[NR-eGR]  Metal3  (3H)           929    23 
[NR-eGR]  Metal4  (4V)            71     0 
[NR-eGR]  Metal5  (5H)             0     0 
[NR-eGR]  Metal6  (6V)             0     0 
[NR-eGR]  Metal7  (7H)             0     0 
[NR-eGR]  Metal8  (8V)             0     0 
[NR-eGR]  Metal9  (9H)             0     0 
[NR-eGR] ----------------------------------
[NR-eGR]          Total         1897  1003 
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Total half perimeter of net bounding box: 1555um
[NR-eGR] Total length: 1897um, number of vias: 1003
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Total eGR-routed clock nets wire length: 134um, number of vias: 46
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Finished Early Global Route kernel ( CPU: 0.02 sec, Real: 0.38 sec, Curr Mem: 1802.97 MB )
Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'pre_route' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
pre_route RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
RCMode: PreRoute
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
PreRoute extraction is honoring NDR/Shielding/ExtraSpace for clock nets.
Updating RC grid for preRoute extraction ...
Initializing multi-corner resistance tables ...
PreRoute RC Extraction DONE (CPU Time: 0:00:00.0  Real Time: 0:00:00.0  MEM: 1802.973M)
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1811.02)
*** Calculating scaling factor for max_timing libraries using the default operating condition of each library.
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1875.76 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=1875.76 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:00.0 totSessionCpu=0:00:59.5 mem=1875.8M)

------------------------------------------------------------------
             Initial Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+
|     Setup mode     |   all   |
+--------------------+---------+
|           WNS (ns):| -0.506  |
|           TNS (ns):| -2.630  |
|    Violating Paths:|    8    |
|          All Paths:|   38    |
+--------------------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      1 (1)       |   -0.008   |      1 (1)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.794%
------------------------------------------------------------------
**opt_design ... cpu = 0:00:01, real = 0:00:01, mem = 1788.7M, totSessionCpu=0:01:00 **
*** InitOpt #1 [finish] (place_opt_design #1) : cpu/real = 0:00:01.0/0:00:01.4 (0.7), totSession cpu/real = 0:00:59.5/0:09:04.3 (0.1), mem = 1828.8M
** INFO : this run is activating medium effort placeOptDesign flow
*** Starting optimizing excluded clock nets MEM= 1828.8M) ***
*info: No excluded clock nets to be optimized.
*** Finished optimizing excluded clock nets (CPU Time= 0:00:00.0  MEM= 1828.8M) ***
GigaOpt Checkpoint: Internal congRefineRouteType -preCTS -congThreshold 0.001 -rescheduleForCongestion  -aggressiveCongestionMode  -resetVeryShortNets -resetShortNets -useSpineBased -rescheduleForAdherence 
Begin: GigaOpt Route Type Constraints Refinement
*** CongRefineRouteType #1 [begin] (place_opt_design #1) : totSession cpu/real = 0:00:59.6/0:09:04.3 (0.1), mem = 1828.8M
Updated routing constraints on 0 nets.
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None
*** CongRefineRouteType #1 [finish] (place_opt_design #1) : cpu/real = 0:00:00.0/0:00:00.0 (0.8), totSession cpu/real = 0:00:59.6/0:09:04.4 (0.1), mem = 1991.3M
End: GigaOpt Route Type Constraints Refinement
The useful skew maximum allowed delay set by user is: 1
*** SimplifyNetlist #1 [begin] (place_opt_design #1) : totSession cpu/real = 0:00:59.6/0:09:04.4 (0.1), mem = 1914.3M
Info: 1 clock net  excluded from IPO operation.

Footprint cell information for calculating maxBufDist
*info: There are 16 candidate Buffer cells
*info: There are 19 candidate Inverter cells


Netlist preparation processing... 
Removed 0 instance
*info: Marking 0 isolation instances dont touch
*info: Marking 0 level shifter instances dont touch
*** SimplifyNetlist #1 [finish] (place_opt_design #1) : cpu/real = 0:00:00.7/0:00:00.7 (1.0), totSession cpu/real = 0:01:00.3/0:09:05.1 (0.1), mem = 1931.7M
Begin: GigaOpt high fanout net optimization
GigaOpt HFN: use maxLocalDensity 1.2
GigaOpt Checkpoint: Internal optDRV -useLevelizedBufferTreeOnly -auxMaxFanoutCountLimit 500 -largeScaleFixing -maxIter 1 -maxLocalDensity 1.2 -numThreads 1 -preCTS -preRouteDontEndWithRefinePlaceIncrSteinerRouteDC
*** DrvOpt #1 [begin] (place_opt_design #1) : totSession cpu/real = 0:01:00.4/0:09:05.1 (0.1), mem = 1931.7M
Info: 1 clock net  excluded from IPO operation.
*** DrvOpt #1 [finish] (place_opt_design #1) : cpu/real = 0:00:00.5/0:00:00.5 (1.0), totSession cpu/real = 0:01:00.9/0:09:05.6 (0.1), mem = 1931.8M
GigaOpt HFN: restore maxLocalDensity to 0.98
End: GigaOpt high fanout net optimization
Begin: GigaOpt DRV Optimization
GigaOpt Checkpoint: Internal optDRV -max_tran -max_cap -maxLocalDensity 1.2 -numThreads 1 -largeScaleFixing -maxIter 2 -preCTS -preRouteDontEndWithRefinePlaceIncrSteinerRouteDC
*** DrvOpt #2 [begin] (place_opt_design #1) : totSession cpu/real = 0:01:00.9/0:09:05.6 (0.1), mem = 1931.8M
Info: 1 clock net  excluded from IPO operation.
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
|        max-tran       |        max-cap        |  max-fanout |  max-length |       setup       |        |        |        |       |          |         |
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
| nets | terms|  wViol  | nets | terms|  wViol  | nets | terms| nets | terms|   WNS   |   TNS   |  #Buf  |  #Inv  | #Resize|Density|   Real   |   Mem   |
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
|     0|     0|     0.00|     1|     1|    -0.02|     0|     0|     0|     0|    -0.51|    -2.63|       0|       0|       0| 49.79%|          |         |
|     0|     0|     0.00|     0|     0|     0.00|     0|     0|     0|     0|    -0.51|    -2.63|       0|       0|       1| 49.79%| 0:00:00.0|  2014.6M|
|     0|     0|     0.00|     0|     0|     0.00|     0|     0|     0|     0|    -0.51|    -2.63|       0|       0|       0| 49.79%| 0:00:00.0|  2014.6M|
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None

*** Finish DRV Fixing (cpu=0:00:00.0 real=0:00:00.0 mem=2014.6M) ***

*** DrvOpt #2 [finish] (place_opt_design #1) : cpu/real = 0:00:00.1/0:00:00.1 (1.0), totSession cpu/real = 0:01:01.0/0:09:05.7 (0.1), mem = 1934.6M
End: GigaOpt DRV Optimization
GigaOpt DRV: restore maxLocalDensity to 0.98
**opt_design ... cpu = 0:00:02, real = 0:00:02, mem = 1876.6M, totSessionCpu=0:01:01 **

Active setup views:
 wc_analysis
  Dominating endpoints: 0
  Dominating TNS: -0.000

Begin: GigaOpt Global Optimization
*info: use new DP (enabled)
GigaOpt Checkpoint: Internal globalOpt -maxLocalDensity 1.2 -numThreads 1 -preCTS -rebufferAll -preRouteDontEndWithRefinePlaceIncrSteinerRouteDC -enableHighLayerOpt -maxIter 50 -maxIterForLEPG 50
Info: 1 clock net  excluded from IPO operation.
*** GlobalOpt #1 [begin] (place_opt_design #1) : totSession cpu/real = 0:01:01.0/0:09:05.7 (0.1), mem = 1972.7M
*info: 1 clock net excluded
*info: 29 no-driver nets excluded.
** GigaOpt Global Opt WNS Slack -0.506  TNS Slack -2.630 
+--------+--------+---------+------------+--------+-----------+---------+---------------------------+
|  WNS   |  TNS   | Density |    Real    |  Mem   |Worst View |Pathgroup|         End Point         |
+--------+--------+---------+------------+--------+-----------+---------+---------------------------+
|  -0.506|  -2.630|   49.79%|   0:00:00.0| 1991.8M|wc_analysis|  default| vref_reg[9]/D             |
|  -0.157|  -0.518|   49.90%|   0:00:00.0| 2022.4M|wc_analysis|  default| vref_reg[9]/D             |
|  -0.157|  -0.518|   49.90%|   0:00:00.0| 2022.4M|wc_analysis|  default| vref_reg[9]/D             |
|  -0.157|  -0.518|   49.90%|   0:00:00.0| 2022.4M|wc_analysis|  default| vref_reg[9]/D             |
|   0.000|   0.000|   50.00%|   0:00:00.0| 2022.4M|         NA|       NA| NA                        |
+--------+--------+---------+------------+--------+-----------+---------+---------------------------+

*** Finish pre-CTS Global Setup Fixing (cpu=0:00:00.0 real=0:00:00.0 mem=2022.4M) ***

*** Finish pre-CTS Setup Fixing (cpu=0:00:00.0 real=0:00:00.0 mem=2022.4M) ***
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None
** GigaOpt Global Opt End WNS Slack 0.000  TNS Slack 0.000 
*** GlobalOpt #1 [finish] (place_opt_design #1) : cpu/real = 0:00:00.6/0:00:00.6 (1.0), totSession cpu/real = 0:01:01.6/0:09:06.4 (0.1), mem = 1943.3M
End: GigaOpt Global Optimization
*** Timing Is met
*** Check timing (0:00:00.0)
GigaOpt Checkpoint: Internal reclaim -numThreads 1 -preCTS -force -doRemoveUselessTerm -tgtSlackMult 3 -routeType -noRouteTypeResizePolish -noViewPrune -weedwhack -nonLegal -nativePathGroupFlow
Info: 1 clock net  excluded from IPO operation.
Begin: Area Reclaim Optimization
*** AreaOpt #1 [begin] (place_opt_design #1) : totSession cpu/real = 0:01:01.6/0:09:06.4 (0.1), mem = 2000.5M
Reclaim Optimization WNS Slack 0.000  TNS Slack 0.000 Density 50.00
+---------+---------+--------+--------+------------+--------+
| Density | Commits |  WNS   |  TNS   |    Real    |  Mem   |
+---------+---------+--------+--------+------------+--------+
|   50.00%|        -|   0.000|   0.000|   0:00:00.0| 2002.5M|
|   50.00%|        0|   0.000|   0.000|   0:00:00.0| 2002.5M|
|   50.00%|        0|   0.000|   0.000|   0:00:00.0| 2002.5M|
|   50.00%|        0|   0.000|   0.000|   0:00:00.0| 2002.5M|
|   50.00%|        0|   0.000|   0.000|   0:00:00.0| 2002.5M|
|   50.00%|        0|   0.000|   0.000|   0:00:00.0| 2002.5M|
+---------+---------+--------+--------+------------+--------+
Reclaim Optimization End WNS Slack 0.000  TNS Slack 0.000 Density 50.00
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None

Number of times islegalLocAvaiable called = 0 skipped = 0, called in commitmove = 0, skipped in commitmove = 0
End: Core Area Reclaim Optimization (cpu = 0:00:00.5) (real = 0:00:01.0) **
*** AreaOpt #1 [finish] (place_opt_design #1) : cpu/real = 0:00:00.5/0:00:00.5 (1.0), totSession cpu/real = 0:01:02.1/0:09:06.9 (0.1), mem = 2002.5M
Executing incremental physical updates
Executing incremental physical updates
End: Area Reclaim Optimization (cpu=0:00:01, real=0:00:01, mem=1945.47M, totSessionCpu=0:01:02).
*** IncrReplace #1 [begin] (place_opt_design #1) : totSession cpu/real = 0:01:02.1/0:09:06.9 (0.1), mem = 1945.5M

*** Start incrementalPlace ***
No Views given, use default active views for adaptive view pruning
SKP will enable view:
  wc_analysis
[NR-eGR] Num Prerouted Nets = 0  Num Prerouted Wires = 0
[NR-eGR] Read 115 nets ( ignored 0 )
[NR-eGR] There are 1 clock nets ( 0 with NDR ).
[NR-eGR] Layer group 1: route 115 net(s) in layer range [2, 9]
[NR-eGR] Early Global Route overflow of layer group 1: 0.00% H + 0.00% V. EstWL: 1.774800e+03um
[NR-eGR] Overflow after Early Global Route 0.00% H + 0.00% V
Early Global Route congestion estimation runtime: 0.40 seconds, mem = 1947.5M
Local HotSpot Analysis: normalized max congestion hotspot area = 0.00, normalized total congestion hotspot area = 0.00 (area is in unit of 4 std-cell row bins)

=== incrementalPlace Internal Loop 1 ===
*** Finished SKP initialization (cpu=0:00:00.0, real=0:00:00.0)***
Iteration  4: Total net bbox = 1.148e+03 (5.19e+02 6.29e+02)
              Est.  stn bbox = 1.328e+03 (6.01e+02 7.28e+02)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1931.4M
Iteration  5: Total net bbox = 1.132e+03 (4.63e+02 6.69e+02)
              Est.  stn bbox = 1.311e+03 (5.39e+02 7.73e+02)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1931.4M
Iteration  6: Total net bbox = 1.289e+03 (5.81e+02 7.08e+02)
              Est.  stn bbox = 1.479e+03 (6.69e+02 8.10e+02)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1931.4M
Iteration  7: Total net bbox = 1.245e+03 (5.77e+02 6.68e+02)
              Est.  stn bbox = 1.422e+03 (6.57e+02 7.65e+02)
              cpu = 0:00:00.0 real = 0:00:00.0 mem = 1931.4M
Move report: Timing Driven Placement moves 107 insts, mean move: 7.05 um, max move: 23.81 um 
	Max move on inst (g2195): (41.76, 39.15) --> (31.00, 26.10)

Finished Incremental Placement (cpu=0:00:00.1, real=0:00:00.0, mem=1931.4M)
**WARN: (IMPSP-9025):	No scan chain specified/traced.
Type 'man IMPSP-9025' for more detail.
*** Starting place_detail (0:01:02 mem=1931.4M) ***
Total net bbox length = 1.333e+03 (6.556e+02 6.771e+02) (ext = 2.124e+02)
**WARN: (IMPSP-5140):	Global net connect rules have not been created. Added  insts would have no supply connectivity, and would fail DRC.
Type 'man IMPSP-5140' for more detail.
**WARN: (IMPSP-315):	Found 107 instances insts with no PG Term connections.
Type 'man IMPSP-315' for more detail.
Move report: Detail placement moves 107 insts, mean move: 0.42 um, max move: 3.77 um 
	Max move on inst (g2200__1881): (14.79, 15.66) --> (11.02, 15.66)
	Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 1931.4MB
Summary Report:
Instances move: 107 (out of 107 movable)
Instances flipped: 0
Mean displacement: 0.42 um
Max displacement: 3.77 um (Instance: g2200__1881) (14.787, 15.659) -> (11.02, 15.66)
	Length: 4 sites, height: 1 rows, site name: gsclib090site, cell type: NAND2XL
Total net bbox length = 1.292e+03 (6.068e+02 6.857e+02) (ext = 2.110e+02)
Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 1931.4MB
*** Finished place_detail (0:01:02 mem=1931.4M) ***
[NR-eGR] Num Prerouted Nets = 0  Num Prerouted Wires = 0
[NR-eGR] Read 115 nets ( ignored 0 )
[NR-eGR] There are 1 clock nets ( 0 with NDR ).
[NR-eGR] Layer group 1: route 115 net(s) in layer range [2, 9]
[NR-eGR] Early Global Route overflow of layer group 1: 0.00% H + 0.00% V. EstWL: 1.435500e+03um
[NR-eGR] Overflow after Early Global Route 0.00% H + 0.00% V
Early Global Route congestion estimation runtime: 0.36 seconds, mem = 1931.4M
Local HotSpot Analysis: normalized max congestion hotspot area = 0.00, normalized total congestion hotspot area = 0.00 (area is in unit of 4 std-cell row bins)
[NR-eGR]                 Length (um)  Vias 
[NR-eGR] ----------------------------------
[NR-eGR]  Metal1  (1H)             0   398 
[NR-eGR]  Metal2  (2V)           842   603 
[NR-eGR]  Metal3  (3H)           689    15 
[NR-eGR]  Metal4  (4V)            30     0 
[NR-eGR]  Metal5  (5H)             0     0 
[NR-eGR]  Metal6  (6V)             0     0 
[NR-eGR]  Metal7  (7H)             0     0 
[NR-eGR]  Metal8  (8V)             0     0 
[NR-eGR]  Metal9  (9H)             0     0 
[NR-eGR] ----------------------------------
[NR-eGR]          Total         1560  1016 
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Total half perimeter of net bounding box: 1292um
[NR-eGR] Total length: 1560um, number of vias: 1016
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Total eGR-routed clock nets wire length: 116um, number of vias: 51
[NR-eGR] --------------------------------------------------------------------------
Early Global Route wiring runtime: 0.00 seconds, mem = 1931.4M
0 delay mode for cte disabled.

*** Finished incrementalPlace (cpu=0:00:00.2, real=0:00:01.0)***
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1931.4M)
Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'pre_route' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
pre_route RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
RCMode: PreRoute
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
PreRoute extraction is honoring NDR/Shielding/ExtraSpace for clock nets.
Updating RC grid for preRoute extraction ...
Initializing multi-corner resistance tables ...
PreRoute RC Extraction DONE (CPU Time: 0:00:00.0  Real Time: 0:00:00.0  MEM: 1931.367M)
Compute RC Scale Done ...
**opt_design ... cpu = 0:00:04, real = 0:00:05, mem = 1856.7M, totSessionCpu=0:01:02 **
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1927.47)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1986.68 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=1986.68 CPU=0:00:00.0 REAL=0:00:00.0)
*** IncrReplace #1 [finish] (place_opt_design #1) : cpu/real = 0:00:00.4/0:00:01.1 (0.3), totSession cpu/real = 0:01:02.5/0:09:08.0 (0.1), mem = 1986.7M
*** Timing Is met
*** Check timing (0:00:00.0)
*** Timing Is met
*** Check timing (0:00:00.0)
GigaOpt Checkpoint: Internal reclaim -numThreads 1 -customPhyUpdate -noGCompAndPhase -ensureOneAreaReclaim -force -svrReclaim -rtrShortNets -allowDegradingShortNetRemoval -preCTS -tgtSlackMult 2 -wtns -noRouteTypeResizePolish -noViewPrune -nativePathGroupFlow
Info: 1 clock net  excluded from IPO operation.
Begin: Area Reclaim Optimization
*** AreaOpt #2 [begin] (place_opt_design #1) : totSession cpu/real = 0:01:02.5/0:09:08.0 (0.1), mem = 2005.8M
Reclaim Optimization WNS Slack 0.000  TNS Slack 0.000 Density 50.00
+---------+---------+--------+--------+------------+--------+
| Density | Commits |  WNS   |  TNS   |    Real    |  Mem   |
+---------+---------+--------+--------+------------+--------+
|   50.00%|        -|   0.000|   0.000|   0:00:00.0| 2005.8M|
|   50.00%|        0|   0.000|   0.000|   0:00:00.0| 2005.8M|
|   50.00%|        0|   0.000|   0.000|   0:00:00.0| 2005.8M|
|   49.95%|        1|   0.000|   0.000|   0:00:00.0| 2024.8M|
|   49.95%|        0|   0.000|   0.000|   0:00:00.0| 2024.8M|
|   49.95%|        0|   0.000|   0.000|   0:00:00.0| 2024.8M|
+---------+---------+--------+--------+------------+--------+
Reclaim Optimization End WNS Slack 0.000  TNS Slack 0.000 Density 49.95
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None

Number of times islegalLocAvaiable called = 1 skipped = 0, called in commitmove = 1, skipped in commitmove = 0
End: Core Area Reclaim Optimization (cpu = 0:00:00.1) (real = 0:00:00.0) **
*** Starting place_detail (0:01:03 mem=2019.8M) ***
Total net bbox length = 1.292e+03 (6.068e+02 6.857e+02) (ext = 2.110e+02)
**WARN: (IMPSP-5140):	Global net connect rules have not been created. Added  insts would have no supply connectivity, and would fail DRC.
Type 'man IMPSP-5140' for more detail.
**WARN: (IMPSP-315):	Found 107 instances insts with no PG Term connections.
Type 'man IMPSP-315' for more detail.
Move report: Detail placement moves 0 insts, mean move: 0.00 um, max move: 0.00 um 
	Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 2019.8MB
Summary Report:
Instances move: 0 (out of 107 movable)
Instances flipped: 0
Mean displacement: 0.00 um
Max displacement: 0.00 um 
Total net bbox length = 1.292e+03 (6.068e+02 6.857e+02) (ext = 2.110e+02)
Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 2019.8MB
*** Finished place_detail (0:01:03 mem=2019.8M) ***
*** maximum move = 0.00 um ***
*** Finished re-routing un-routed nets (2019.8M) ***

*** Finish Physical Update (cpu=0:00:00.0 real=0:00:00.0 mem=2019.8M) ***
*** AreaOpt #2 [finish] (place_opt_design #1) : cpu/real = 0:00:00.1/0:00:00.1 (1.0), totSession cpu/real = 0:01:02.7/0:09:08.1 (0.1), mem = 2019.8M
End: Area Reclaim Optimization (cpu=0:00:00, real=0:00:00, mem=1943.76M, totSessionCpu=0:01:03).
Begin: GigaOpt postEco DRV Optimization
GigaOpt Checkpoint: Internal optDRV -inPostEcoStage -smallScaleFixing -maxIter 3 -max_tran -max_cap -maxLocalDensity 0.98 -numThreads 1 -preRouteDontEndWithRefinePlaceIncrSteinerRouteDC -preCTS
*** DrvOpt #3 [begin] (place_opt_design #1) : totSession cpu/real = 0:01:02.7/0:09:08.2 (0.1), mem = 1943.8M
Info: 1 clock net  excluded from IPO operation.
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
|        max-tran       |        max-cap        |  max-fanout |  max-length |       setup       |        |        |        |       |          |         |
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
| nets | terms|  wViol  | nets | terms|  wViol  | nets | terms| nets | terms|   WNS   |   TNS   |  #Buf  |  #Inv  | #Resize|Density|   Real   |   Mem   |
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
|     0|     0|     0.00|     0|     0|     0.00|     0|     0|     0|     0|     0.07|     0.00|       0|       0|       0| 49.95%|          |         |
|     0|     0|     0.00|     0|     0|     0.00|     0|     0|     0|     0|     0.07|     0.00|       0|       0|       0| 49.95%| 0:00:00.0|  2001.0M|
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None

*** Finish DRV Fixing (cpu=0:00:00.0 real=0:00:00.0 mem=2001.0M) ***

*** DrvOpt #3 [finish] (place_opt_design #1) : cpu/real = 0:00:00.1/0:00:00.1 (1.0), totSession cpu/real = 0:01:02.8/0:09:08.2 (0.1), mem = 1943.9M
End: GigaOpt postEco DRV Optimization
Running refinePlace -preserveRouting true -hardFence false
*** Starting place_detail (0:01:03 mem=1943.9M) ***
**WARN: (IMPSP-5140):	Global net connect rules have not been created. Added  insts would have no supply connectivity, and would fail DRC.
Type 'man IMPSP-5140' for more detail.
**WARN: (IMPSP-315):	Found 107 instances insts with no PG Term connections.
Type 'man IMPSP-315' for more detail.

Starting Small incrNP...
Skipped incrNP (cpu=0:00:00.0, real=0:00:00.0, mem=1943.9M)
End of Small incrNP (cpu=0:00:00.0, real=0:00:00.0)
Move report: Detail placement moves 0 insts, mean move: 0.00 um, max move: 0.00 um 
	Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 1943.9MB
Summary Report:
Instances move: 0 (out of 107 movable)
Instances flipped: 0
Mean displacement: 0.00 um
Max displacement: 0.00 um 
Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 1943.9MB
*** Finished place_detail (0:01:03 mem=1943.9M) ***
Register exp ratio and priority group on 0 nets on 115 nets : 

Active setup views:
 wc_analysis
  Dominating endpoints: 0
  Dominating TNS: -0.000

Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'pre_route' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
pre_route RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
RCMode: PreRoute
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
PreRoute extraction is honoring NDR/Shielding/ExtraSpace for clock nets.
Skipped RC grid update for preRoute extraction.
Initializing multi-corner resistance tables ...
PreRoute RC Extraction DONE (CPU Time: 0:00:00.0  Real Time: 0:00:00.0  MEM: 1972.555M)
Skewing Data Summary (End_of_FINAL)
--------------------------------------------------
 Total skewed count:0
--------------------------------------------------
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1970.55)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1987.6 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=1987.6 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:00.0 totSessionCpu=0:01:03 mem=1987.6M)
[NR-eGR] Num Prerouted Nets = 0  Num Prerouted Wires = 0
[NR-eGR] Read 115 nets ( ignored 0 )
[NR-eGR] There are 1 clock nets ( 0 with NDR ).
[NR-eGR] Layer group 1: route 115 net(s) in layer range [2, 9]
[NR-eGR] Early Global Route overflow of layer group 1: 0.00% H + 0.00% V. EstWL: 1.435500e+03um
[NR-eGR] Overflow after Early Global Route 0.00% H + 0.00% V
[NR-eGR] Finished Early Global Route kernel ( CPU: 0.02 sec, Real: 0.35 sec, Curr Mem: 1987.60 MB )
[hotspot] +------------+---------------+---------------+
[hotspot] |            |   max hotspot | total hotspot |
[hotspot] +------------+---------------+---------------+
[hotspot] | normalized |          0.00 |          0.00 |
[hotspot] +------------+---------------+---------------+
Local HotSpot Analysis: normalized max congestion hotspot area = 0.00, normalized total congestion hotspot area = 0.00 (area is in unit of 4 std-cell row bins)
[hotspot] Hotspot report including placement blocked areas
[hotspot] +------------+---------------+---------------+
[hotspot] |            |   max hotspot | total hotspot |
[hotspot] +------------+---------------+---------------+
[hotspot] | normalized |          0.00 |          0.00 |
[hotspot] +------------+---------------+---------------+
Local HotSpot Analysis (blockage included): normalized max congestion hotspot area = 0.00, normalized total congestion hotspot area = 0.00 (area is in unit of 4 std-cell row bins)
Reported timing to dir ./timingReports
**opt_design ... cpu = 0:00:04, real = 0:00:05, mem = 1894.4M, totSessionCpu=0:01:03 **

------------------------------------------------------------------
     opt_design Final Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.070  |  0.070  |  0.279  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
**opt_design ... cpu = 0:00:04, real = 0:00:06, mem = 1894.7M, totSessionCpu=0:01:03 **
*** Finished opt_design ***
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                       0.000 ns          0.070 ns  final
UM: Running design category ...
------------------------------------------------------------
	Current design flip-flop statistics

Single-Bit FF Count          :           17
Multi-Bit FF Count           :            0
Total Bit Count              :           17
Total FF Count               :           17
Bits Per Flop                :        1.000
Total Clock Pin Cap(FF)      :       27.774
Multibit Conversion Ratio(%) :         0.00
------------------------------------------------------------
------------------------------------------------------------
            Multi-bit cell usage statistics

------------------------------------------------------------
============================================================
Sequential Multibit cells usage statistics
------------------------------------------------------------
            Not Merged-bits         Merged-bits     Multibit Conversion %     Bits Per Flop
------------------------------------------------------------
-FlipFlops               17                    0        0.00                    1.00
------------------------------------------------------------

------------------------------------------------------------
Seq_Mbit libcell              Bitwidth        Count
------------------------------------------------------------
Total 0
============================================================
------------------------------------------------------------
Category            Num of Insts Rejected     Reasons
------------------------------------------------------------
------------------------------------------------------------
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:          21.27            181          0.000 ns          0.070 ns  opt_design_prects
Disable CTE adjustment.
#optDebug: fT-D <X 1 0 0 0>
**place_opt_design ... cpu = 0:00:05, real = 0:00:06, mem = 1864.8M **
*** Finished GigaPlace ***

*** Summary of all messages that are not suppressed in this session:
Severity  ID               Count  Summary                                  
WARNING   IMPEXT-6197          3  The Cap table file is not specified. Thi...
WARNING   IMPEXT-3530          3  The process node is not set. Use the com...
WARNING   IMPSP-5140           3  Global net connect rules have not been c...
WARNING   IMPSP-315            3  Found %d instances insts with no PG Term...
WARNING   IMPSP-9025           1  No scan chain specified/traced.          
*** Message Summary: 13 warning(s), 0 error(s)

*** place_opt_design #1 [finish] : cpu/real = 0:00:04.5/0:00:06.6 (0.7), totSession cpu/real = 0:01:03.0/0:09:09.5 (0.1), mem = 1864.8M
@innovus 2> Creating clock tree spec for modes (timing configs): constraint
cts_spec_config_create_generator_skew_groups=true: create_clock_tree_spec will generate skew groups with a name prefix of "_clock_gen" to balance clock generator connected flops with the clock generator they drive.
Reset timing graph...
Ignoring AAE DB Resetting ...
Reset timing graph done.
Ignoring AAE DB Resetting ...
Analyzing clock structure...
Analyzing clock structure done.
Reset timing graph...
Ignoring AAE DB Resetting ...
Reset timing graph done.
Extracting original clock gating for clk...
  clock_tree clk contains 17 sinks and 0 clock gates.
Extracting original clock gating for clk done.
The skew group clk/constraint was created. It contains 17 sinks and 1 sources.
Checking clock tree convergence...
Checking clock tree convergence done.
Clock tree timing engine global stage delay update for wc_delay:setup.late...
Turning off fast DC mode.
Clock tree timing engine global stage delay update for wc_delay:setup.late done. (took cpu=0:00:00.0 real=0:00:00.0)
*** time_design #3 [begin] : totSession cpu/real = 0:01:23.9/0:13:48.4 (0.1), mem = 1914.7M
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1849.1M)
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1855.17)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1914.38 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=1914.38 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.0 real=0:00:00.0 totSessionCpu=0:01:24 mem=1914.4M)

------------------------------------------------------------------
         time_design Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.071  |  0.071  |  0.279  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
Reported timing to dir timingReports
Total CPU time: 0.15 sec
Total Real time: 1.0 sec
Total Memory Usage: 1867.5625 Mbytes
*** time_design #3 [finish] : cpu/real = 0:00:00.1/0:00:00.8 (0.2), totSession cpu/real = 0:01:24.1/0:13:49.1 (0.1), mem = 1867.6M
@innovus 2> *** time_design #4 [begin] : totSession cpu/real = 0:01:25.2/0:14:05.6 (0.1), mem = 1867.6M
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1867.6M)

------------------------------------------------------------------
         time_design Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.071  |  0.071  |  0.279  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
Reported timing to dir timingReports
Total CPU time: 0.09 sec
Total Real time: 1.0 sec
Total Memory Usage: 1867.75 Mbytes
*** time_design #4 [finish] : cpu/real = 0:00:00.1/0:00:00.7 (0.1), totSession cpu/real = 0:01:25.3/0:14:06.3 (0.1), mem = 1867.8M
@innovus 2> *** time_design #5 [begin] : totSession cpu/real = 0:01:27.9/0:14:43.8 (0.1), mem = 1874.5M
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1853.0M)
Starting delay calculation for Hold views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1859.05)
*** Calculating scaling factor for min_timing libraries using the default operating condition of each library.
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=1916.27 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=1916.27 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:00.0 totSessionCpu=0:01:28 mem=1916.3M)

------------------------------------------------------------------
         time_design Summary
------------------------------------------------------------------

Hold views included:
 bc_analysis 

+--------------------+---------+---------+---------+
|     Hold mode      |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.008  |  0.305  |  0.008  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

Density: 49.949%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
Reported timing to dir timingReports
Total CPU time: 0.23 sec
Total Real time: 0.0 sec
Total Memory Usage: 1852.773438 Mbytes
*** time_design #5 [finish] : cpu/real = 0:00:00.2/0:00:00.2 (1.0), totSession cpu/real = 0:01:28.2/0:14:44.0 (0.1), mem = 1852.8M
@innovus 2> **opt_design ... cpu = 0:00:00, real = 0:00:00, mem = 1779.7M, totSessionCpu=0:01:37 **
*** opt_design #1 [begin] : totSession cpu/real = 0:01:36.5/0:16:44.1 (0.1), mem = 1853.0M
GigaOpt running with 1 threads.
*** InitOpt #1 [begin] (opt_design #1) : totSession cpu/real = 0:01:36.5/0:16:44.1 (0.1), mem = 1853.0M
**INFO: User settings:
delaycal_default_net_delay                                     1000ps
delaycal_default_net_load                                      0.5pf
delaycal_enable_high_fanout                                    true
delaycal_ignore_net_load                                       false
delaycal_input_transition_delay                                0.1ps
delaycal_socv_accuracy_mode                                    low
delaycal_use_default_delay_limit                               1000
setAnalysisMode -cts                                           postCTS
setAnalysisMode -skew                                          true
setAnalysisMode -virtualIPO                                    false
setDelayCalMode -engine                                        aae
extract_rc_engine                                              pre_route
opt_drv_fix_max_cap                                            true
opt_drv_fix_max_tran                                           true
opt_drv_margin                                                 0.0
opt_fix_drv                                                    true
opt_fix_fanout_load                                            false
opt_resize_flip_flops                                          true
opt_setup_target_slack                                         0.0
opt_useful_skew_max_allowed_delay                              1.0
opt_useful_skew_no_boundary                                    false
opt_view_pruning_hold_views_active_list                        { bc_analysis }
opt_view_pruning_setup_views_active_list                       { wc_analysis }
opt_view_pruning_setup_views_persistent_list                   { wc_analysis}
opt_view_pruning_tdgr_setup_views_persistent_list              { wc_analysis}
place_design_floorplan_mode                                    false
place_detail_check_route                                       false
place_detail_preserve_routing                                  true
place_detail_remove_affected_routing                           false
place_detail_swap_eeq_cells                                    false
place_global_clock_gate_aware                                  true
place_global_cong_effort                                       auto
place_global_ignore_scan                                       true
place_global_ignore_spare                                      false
place_global_module_aware_spare                                false
place_global_place_io_pins                                     true
place_global_reorder_scan                                      true
setPlaceMode -powerDriven                                      false
setPlaceMode -timingDriven                                     true
route_early_global_honor_partition_pin_guide                   true
route_early_global_honor_power_domain                          false
getAnalysisMode -cts                                           postCTS
getAnalysisMode -skew                                          true
getAnalysisMode -virtualIPO                                    false
getDelayCalMode -engine                                        aae
getPlaceMode -powerDriven                                      false
getPlaceMode -timingDriven                                     true
get_power_analysis_mode -report_power_quiet                    false
getNanoRouteMode -timingEngine                                 {}
getAnalysisMode -cts                                           postCTS
getAnalysisMode -skew                                          true
getAnalysisMode -virtualIPO                                    false
**INFO: set_db design_flow_effort standard -> setting 'set_db opt_all_end_points true' for the duration of this command.
Need call spDPlaceInit before registerPrioInstLoc.
**opt_design ... cpu = 0:00:05, real = 0:00:05, mem = 1802.4M, totSessionCpu=0:01:42 **
*** opt_design -post_cts ***
DRC Margin: user margin 0.0; extra margin 0.2
Hold Target Slack: user slack 0
Setup Target Slack: user slack 0; extra slack 0.0
set_db opt_useful_skew_eco_route false
Multi-VT timing optimization disabled based on library information.
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1862.8M)
Compute RC Scale Done ...
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=2045.67)
*** Calculating scaling factor for max_timing libraries using the default operating condition of each library.
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2057.19 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2057.19 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:00.0 totSessionCpu=0:01:42 mem=2057.2M)

------------------------------------------------------------------
             Initial Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.071  |  0.071  |  0.279  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
**opt_design ... cpu = 0:00:06, real = 0:00:05, mem = 1905.3M, totSessionCpu=0:01:42 **
*** InitOpt #1 [finish] (opt_design #1) : cpu/real = 0:00:05.6/0:00:05.6 (1.0), totSession cpu/real = 0:01:42.1/0:16:49.7 (0.1), mem = 1963.2M
** INFO : this run is activating low effort ccoptDesign flow
OPTC: m1 20.0 20.0
#optDebug: fT-E <X 2 0 0 1>
-congRepairInPostCTS false                 # bool, default=false, private
GigaOpt Checkpoint: Internal congRefineRouteType -postCTS -congThreshold 0.001 -rescheduleForCongestion -resetVeryShortNets -resetShortNets -useSpineBased -rescheduleForAdherence -minSlack 71.8
Begin: GigaOpt Route Type Constraints Refinement
*** CongRefineRouteType #1 [begin] (opt_design #1) : totSession cpu/real = 0:01:42.2/0:16:49.7 (0.1), mem = 1963.2M
Updated routing constraints on 0 nets.
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None
*** CongRefineRouteType #1 [finish] (opt_design #1) : cpu/real = 0:00:00.0/0:00:00.0 (0.0), totSession cpu/real = 0:01:42.2/0:16:49.7 (0.1), mem = 1963.2M
End: GigaOpt Route Type Constraints Refinement
*** Starting optimizing excluded clock nets MEM= 1963.2M) ***
*info: There are no clock nets marked defIn, clock nets will not be optimized.
*info: No excluded clock nets to be optimized.
*** Finished optimizing excluded clock nets (CPU Time= 0:00:00.0  MEM= 1963.2M) ***
*** Starting optimizing excluded clock nets MEM= 1963.2M) ***
*info: There are no clock nets marked defIn, clock nets will not be optimized.
*info: No excluded clock nets to be optimized.
*** Finished optimizing excluded clock nets (CPU Time= 0:00:00.0  MEM= 1963.2M) ***
Info: Done creating the CCOpt slew target map.
Begin: GigaOpt high fanout net optimization
GigaOpt HFN: use maxLocalDensity 1.2
GigaOpt Checkpoint: Internal optDRV -useLevelizedBufferTreeOnly -auxMaxFanoutCountLimit 500 -largeScaleFixing -maxIter 1 -maxLocalDensity 1.2 -numThreads 1 -postCTS -preRouteDontEndWithRefinePlaceIncrSteinerRouteDC
*** DrvOpt #1 [begin] (opt_design #1) : totSession cpu/real = 0:01:42.2/0:16:49.8 (0.1), mem = 1963.2M
Info: 1 clock net  excluded from IPO operation.
*** DrvOpt #1 [finish] (opt_design #1) : cpu/real = 0:00:00.1/0:00:00.1 (0.9), totSession cpu/real = 0:01:42.3/0:16:49.9 (0.1), mem = 1963.3M
GigaOpt HFN: restore maxLocalDensity to 0.98
End: GigaOpt high fanout net optimization
Begin: GigaOpt Global Optimization
*info: use new DP (enabled)
GigaOpt Checkpoint: Internal globalOpt -maxLocalDensity 1.2 -numThreads 1 -postCTS -preRouteDontEndWithRefinePlaceIncrSteinerRouteDC -enableHighLayerOpt -maxIter 50 -maxIterForLEPG 50
Info: 1 clock net  excluded from IPO operation.
*** GlobalOpt #1 [begin] (opt_design #1) : totSession cpu/real = 0:01:42.3/0:16:49.9 (0.1), mem = 1963.3M
*info: 1 clock net excluded
*info: 29 no-driver nets excluded.
** GigaOpt Global Opt WNS Slack 0.000  TNS Slack 0.000 
+--------+--------+---------+------------+--------+-----------+---------+---------------------------+
|  WNS   |  TNS   | Density |    Real    |  Mem   |Worst View |Pathgroup|         End Point         |
+--------+--------+---------+------------+--------+-----------+---------+---------------------------+
|   0.000|   0.000|   49.95%|   0:00:00.0| 2026.6M|wc_analysis|       NA| NA                        |
+--------+--------+---------+------------+--------+-----------+---------+---------------------------+

*** Finish post-CTS Global Setup Fixing (cpu=0:00:00.0 real=0:00:00.0 mem=2026.6M) ***

*** Finish post-CTS Setup Fixing (cpu=0:00:00.0 real=0:00:00.0 mem=2026.6M) ***
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None
** GigaOpt Global Opt End WNS Slack 0.000  TNS Slack 0.000 
*** GlobalOpt #1 [finish] (opt_design #1) : cpu/real = 0:00:00.6/0:00:00.6 (1.0), totSession cpu/real = 0:01:42.9/0:16:50.5 (0.1), mem = 1967.5M
End: GigaOpt Global Optimization
*** Timing Is met
*** Check timing (0:00:00.0)
GigaOpt Checkpoint: Internal reclaim -numThreads 1 -postCTS -doRemoveUselessTerm -tgtSlackMult 3 -routeType -noRouteTypeResizePolish -noViewPrune -weedwhack -nonLegal -nativePathGroupFlow
Info: 1 clock net  excluded from IPO operation.
GigaOpt Checkpoint: Internal reclaim -numThreads 1 -customPhyUpdate -noGCompAndPhase -force -svrReclaim -rtrShortNets -allowDegradingShortNetRemoval -postCTS -tgtSlackMult 2 -wtns -noRouteTypeResizePolish -noViewPrune -nativePathGroupFlow
Info: 1 clock net  excluded from IPO operation.
Begin: Area Reclaim Optimization
*** AreaOpt #1 [begin] (opt_design #1) : totSession cpu/real = 0:01:42.9/0:16:50.5 (0.1), mem = 2022.7M
Usable buffer cells for single buffer setup transform:
CLKBUFX2 BUFX2 CLKBUFX3 BUFX3 CLKBUFX4 BUFX4 CLKBUFX6 BUFX6 CLKBUFX8 BUFX8 CLKBUFX12 BUFX12 CLKBUFX16 BUFX16 CLKBUFX20 BUFX20 
Number of usable buffer cells above: 16
Reclaim Optimization WNS Slack 0.071  TNS Slack 0.000 Density 49.95
+---------+---------+--------+--------+------------+--------+
| Density | Commits |  WNS   |  TNS   |    Real    |  Mem   |
+---------+---------+--------+--------+------------+--------+
|   49.95%|        -|   0.071|   0.000|   0:00:00.0| 2026.8M|
|   49.95%|        0|   0.071|   0.000|   0:00:00.0| 2027.8M|
|   49.95%|        0|   0.071|   0.000|   0:00:00.0| 2027.8M|
|   49.95%|        0|   0.071|   0.000|   0:00:00.0| 2027.8M|
|   49.95%|        0|   0.071|   0.000|   0:00:00.0| 2027.8M|
|   49.95%|        0|   0.071|   0.000|   0:00:00.0| 2027.8M|
+---------+---------+--------+--------+------------+--------+
Reclaim Optimization End WNS Slack 0.071  TNS Slack 0.000 Density 49.95
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None

Number of times islegalLocAvaiable called = 0 skipped = 0, called in commitmove = 0, skipped in commitmove = 0
End: Core Area Reclaim Optimization (cpu = 0:00:00.5) (real = 0:00:01.0) **
*** Starting place_detail (0:01:43 mem=2027.8M) ***
Total net bbox length = 1.292e+03 (6.068e+02 6.857e+02) (ext = 2.110e+02)
**WARN: (IMPSP-5140):	Global net connect rules have not been created. Added  insts would have no supply connectivity, and would fail DRC.
Type 'man IMPSP-5140' for more detail.
**WARN: (IMPSP-315):	Found 107 instances insts with no PG Term connections.
Type 'man IMPSP-315' for more detail.
Move report: Detail placement moves 0 insts, mean move: 0.00 um, max move: 0.00 um 
	Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 2027.8MB
Summary Report:
Instances move: 0 (out of 107 movable)
Instances flipped: 0
Mean displacement: 0.00 um
Max displacement: 0.00 um 
Total net bbox length = 1.292e+03 (6.068e+02 6.857e+02) (ext = 2.110e+02)
Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 2027.8MB
*** Finished place_detail (0:01:43 mem=2027.8M) ***
*** maximum move = 0.00 um ***
*** Finished re-routing un-routed nets (2027.8M) ***

*** Finish Physical Update (cpu=0:00:00.0 real=0:00:00.0 mem=2027.8M) ***
*** AreaOpt #1 [finish] (opt_design #1) : cpu/real = 0:00:00.6/0:00:00.5 (1.0), totSession cpu/real = 0:01:43.5/0:16:51.1 (0.1), mem = 2027.8M
End: Area Reclaim Optimization (cpu=0:00:01, real=0:00:01, mem=1970.67M, totSessionCpu=0:01:43).
postCtsLateCongRepair #1 0
postCtsLateCongRepair #1 0
postCtsLateCongRepair #1 0
postCtsLateCongRepair #1 0
Starting local wire reclaim
*** Starting place_detail (0:01:43 mem=1970.7M) ***
**WARN: (IMPSP-5140):	Global net connect rules have not been created. Added  insts would have no supply connectivity, and would fail DRC.
Type 'man IMPSP-5140' for more detail.
**WARN: (IMPSP-315):	Found 107 instances insts with no PG Term connections.
Type 'man IMPSP-315' for more detail.
*** Finished SKP initialization (cpu=0:00:00.0, real=0:00:00.0)***
Timing cost in AAE based: 174.1104153125021980
Move report: Detail placement moves 6 insts, mean move: 2.75 um, max move: 3.77 um 
	Max move on inst (g2183__1666): (19.43, 26.10) --> (18.27, 28.71)
	Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 1970.7MB
Summary Report:
Instances move: 6 (out of 107 movable)
Instances flipped: 0
Mean displacement: 2.75 um
Max displacement: 3.77 um (Instance: g2183__1666) (19.43, 26.1) -> (18.27, 28.71)
	Length: 4 sites, height: 1 rows, site name: gsclib090site, cell type: NAND2XL
Runtime: CPU: 0:00:00.0 REAL: 0:00:00.0 MEM: 1970.7MB
*** Finished place_detail (0:01:44 mem=1970.7M) ***
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1959.16)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2018.37 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2018.37 CPU=0:00:00.0 REAL=0:00:00.0)
eGR doReRoute: optGuide
[NR-eGR] Num Prerouted Nets = 0  Num Prerouted Wires = 0
[NR-eGR] Read 115 nets ( ignored 0 )
[NR-eGR] There are 1 clock nets ( 0 with NDR ).
[NR-eGR] Layer group 1: route 115 net(s) in layer range [2, 9]
[NR-eGR] Early Global Route overflow of layer group 1: 0.00% H + 0.00% V. EstWL: 1.440720e+03um
[NR-eGR] Overflow after Early Global Route 0.00% H + 0.00% V
[NR-eGR]                 Length (um)  Vias 
[NR-eGR] ----------------------------------
[NR-eGR]  Metal1  (1H)             0   398 
[NR-eGR]  Metal2  (2V)           849   603 
[NR-eGR]  Metal3  (3H)           688    12 
[NR-eGR]  Metal4  (4V)            20     0 
[NR-eGR]  Metal5  (5H)             0     0 
[NR-eGR]  Metal6  (6V)             0     0 
[NR-eGR]  Metal7  (7H)             0     0 
[NR-eGR]  Metal8  (8V)             0     0 
[NR-eGR]  Metal9  (9H)             0     0 
[NR-eGR] ----------------------------------
[NR-eGR]          Total         1557  1013 
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Total half perimeter of net bounding box: 1292um
[NR-eGR] Total length: 1557um, number of vias: 1013
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Total eGR-routed clock nets wire length: 116um, number of vias: 51
[NR-eGR] --------------------------------------------------------------------------
[NR-eGR] Finished Early Global Route kernel ( CPU: 0.04 sec, Real: 0.43 sec, Curr Mem: 1964.85 MB )
Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'pre_route' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
pre_route RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
RCMode: PreRoute
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
PreRoute extraction is honoring NDR/Shielding/ExtraSpace for clock nets.
Updating RC grid for preRoute extraction ...
Initializing multi-corner resistance tables ...
PreRoute RC Extraction DONE (CPU Time: 0:00:00.0  Real Time: 0:00:00.0  MEM: 1964.852M)
Compute RC Scale Done ...
[hotspot] +------------+---------------+---------------+
[hotspot] |            |   max hotspot | total hotspot |
[hotspot] +------------+---------------+---------------+
[hotspot] | normalized |          0.00 |          0.00 |
[hotspot] +------------+---------------+---------------+
Local HotSpot Analysis: normalized max congestion hotspot area = 0.00, normalized total congestion hotspot area = 0.00 (area is in unit of 4 std-cell row bins)
GigaOpt Checkpoint: Internal congRefineRouteType -postCTS -resetVeryShortNets -rescheduleForAdherence  
Begin: GigaOpt Route Type Constraints Refinement
*** CongRefineRouteType #2 [begin] (opt_design #1) : totSession cpu/real = 0:01:43.6/0:16:51.6 (0.1), mem = 1983.9M
Updated routing constraints on 0 nets.
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None
*** CongRefineRouteType #2 [finish] (opt_design #1) : cpu/real = 0:00:00.0/0:00:00.0 (27.3), totSession cpu/real = 0:01:43.6/0:16:51.6 (0.1), mem = 1983.9M
End: GigaOpt Route Type Constraints Refinement
skip EGR on cluster skew clock nets.
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=1981.93)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2019.06 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2019.06 CPU=0:00:00.0 REAL=0:00:00.0)
Begin: GigaOpt postEco DRV Optimization
GigaOpt Checkpoint: Internal optDRV -inPostEcoStage -smallScaleFixing -maxIter 3 -max_tran -max_cap -maxLocalDensity 0.98 -numThreads 1 -preRouteDontEndWithRefinePlaceIncrSteinerRouteDC -postCTS
*** DrvOpt #2 [begin] (opt_design #1) : totSession cpu/real = 0:01:43.7/0:16:51.7 (0.1), mem = 2019.1M
Info: 1 clock net  excluded from IPO operation.
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
|        max-tran       |        max-cap        |  max-fanout |  max-length |       setup       |        |        |        |       |          |         |
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
| nets | terms|  wViol  | nets | terms|  wViol  | nets | terms| nets | terms|   WNS   |   TNS   |  #Buf  |  #Inv  | #Resize|Density|   Real   |   Mem   |
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
|     0|     0|     0.00|     0|     0|     0.00|     0|     0|     0|     0|     0.07|     0.00|       0|       0|       0| 49.95%|          |         |
|     0|     0|     0.00|     0|     0|     0.00|     0|     0|     0|     0|     0.07|     0.00|       0|       0|       0| 49.95%| 0:00:00.0|  2038.1M|
+-------------------------------------------------------------------------------------------------------------------------------------------------------+
Bottom Preferred Layer:
    None
Via Pillar Rule:
    None

*** Finish DRV Fixing (cpu=0:00:00.0 real=0:00:00.0 mem=2038.1M) ***

*** DrvOpt #2 [finish] (opt_design #1) : cpu/real = 0:00:00.1/0:00:00.1 (1.0), totSession cpu/real = 0:01:43.8/0:16:51.8 (0.1), mem = 1977.1M
End: GigaOpt postEco DRV Optimization
**INFO: Skipping refine place as no non-legal commits were detected
#optDebug: fT-D <X 1 0 0 0>
Register exp ratio and priority group on 0 nets on 115 nets : 

Active setup views:
 wc_analysis
  Dominating endpoints: 0
  Dominating TNS: -0.000

Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'pre_route' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
pre_route RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
RCMode: PreRoute
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
PreRoute extraction is honoring NDR/Shielding/ExtraSpace for clock nets.
Updating RC grid for preRoute extraction ...
Initializing multi-corner resistance tables ...
PreRoute RC Extraction DONE (CPU Time: 0:00:00.0  Real Time: 0:00:00.0  MEM: 2005.703M)
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=2003.7)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2021.75 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2021.75 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:00.0 totSessionCpu=0:01:44 mem=2021.8M)
Reported timing to dir ./timingReports
**opt_design ... cpu = 0:00:07, real = 0:00:08, mem = 1925.2M, totSessionCpu=0:01:44 **

------------------------------------------------------------------
     opt_design Final Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.071  |  0.071  |  0.281  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
**opt_design ... cpu = 0:00:07, real = 0:00:08, mem = 1925.4M, totSessionCpu=0:01:44 **
*** Finished opt_design ***
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                       0.000 ns          0.071 ns  final
UM: Running design category ...
------------------------------------------------------------
	Current design flip-flop statistics

Single-Bit FF Count          :           17
Multi-Bit FF Count           :            0
Total Bit Count              :           17
Total FF Count               :           17
Bits Per Flop                :        1.000
Total Clock Pin Cap(FF)      :       27.774
Multibit Conversion Ratio(%) :         0.00
------------------------------------------------------------
------------------------------------------------------------
            Multi-bit cell usage statistics

------------------------------------------------------------
============================================================
Sequential Multibit cells usage statistics
------------------------------------------------------------
            Not Merged-bits         Merged-bits     Multibit Conversion %     Bits Per Flop
------------------------------------------------------------
-FlipFlops               17                    0        0.00                    1.00
------------------------------------------------------------

------------------------------------------------------------
Seq_Mbit libcell              Bitwidth        Count
------------------------------------------------------------
Total 0
============================================================
------------------------------------------------------------
Category            Num of Insts Rejected     Reasons
------------------------------------------------------------
------------------------------------------------------------
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:          40.98            463          0.000 ns          0.071 ns  opt_design_postcts
Info: Destroy the CCOpt slew target map.
*** opt_design #1 [finish] : cpu/real = 0:00:07.5/0:00:08.5 (0.9), totSession cpu/real = 0:01:44.0/0:16:52.6 (0.1), mem = 1979.9M
**opt_design ... cpu = 0:00:00, real = 0:00:00, mem = 1835.2M, totSessionCpu=0:01:44 **
*** opt_design #2 [begin] : totSession cpu/real = 0:01:44.0/0:16:52.6 (0.1), mem = 1900.9M
GigaOpt running with 1 threads.
*** InitOpt #1 [begin] (opt_design #2) : totSession cpu/real = 0:01:44.0/0:16:52.6 (0.1), mem = 1900.9M
**INFO: User settings:
delaycal_default_net_delay                                     1000ps
delaycal_default_net_load                                      0.5pf
delaycal_enable_high_fanout                                    true
delaycal_ignore_net_load                                       false
delaycal_input_transition_delay                                0.1ps
delaycal_socv_accuracy_mode                                    low
delaycal_use_default_delay_limit                               1000
setAnalysisMode -cts                                           postCTS
setAnalysisMode -skew                                          true
setAnalysisMode -virtualIPO                                    false
setDelayCalMode -engine                                        aae
extract_rc_engine                                              pre_route
opt_drv_fix_max_cap                                            true
opt_drv_fix_max_tran                                           true
opt_drv_margin                                                 0.0
opt_fix_drv                                                    true
opt_fix_fanout_load                                            false
opt_resize_flip_flops                                          true
opt_setup_target_slack                                         0.0
opt_useful_skew_eco_route                                      false
opt_useful_skew_max_allowed_delay                              1.0
opt_useful_skew_no_boundary                                    false
opt_view_pruning_setup_views_active_list                       { wc_analysis }
opt_view_pruning_setup_views_persistent_list                   { wc_analysis}
opt_view_pruning_tdgr_setup_views_persistent_list              { wc_analysis}
place_design_floorplan_mode                                    false
place_detail_check_route                                       false
place_detail_preserve_routing                                  true
place_detail_remove_affected_routing                           false
place_detail_swap_eeq_cells                                    false
place_global_clock_gate_aware                                  true
place_global_cong_effort                                       auto
place_global_ignore_scan                                       true
place_global_ignore_spare                                      false
place_global_module_aware_spare                                false
place_global_place_io_pins                                     true
place_global_reorder_scan                                      true
setPlaceMode -powerDriven                                      false
setPlaceMode -timingDriven                                     true
route_early_global_honor_partition_pin_guide                   true
route_early_global_honor_power_domain                          false
getAnalysisMode -cts                                           postCTS
getAnalysisMode -skew                                          true
getAnalysisMode -virtualIPO                                    false
getDelayCalMode -engine                                        aae
getPlaceMode -powerDriven                                      false
getPlaceMode -timingDriven                                     true
get_power_analysis_mode -report_power_quiet                    false
getNanoRouteMode -timingEngine                                 {}
getAnalysisMode -cts                                           postCTS
getAnalysisMode -skew                                          true
getAnalysisMode -virtualIPO                                    false
**INFO: set_db design_flow_effort standard -> setting 'set_db opt_all_end_points true' for the duration of this command.
Need call spDPlaceInit before registerPrioInstLoc.
**opt_design ... cpu = 0:00:05, real = 0:00:05, mem = 1839.9M, totSessionCpu=0:01:49 **
*** opt_design -post_cts ***
DRC Margin: user margin 0.0
Hold Target Slack: user slack 0
Setup Target Slack: user slack 0;
set_db opt_useful_skew_eco_route false
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1901.0M)
Compute RC Scale Done ...
*** InitOpt #1 [finish] (opt_design #2) : cpu/real = 0:00:05.6/0:00:05.6 (1.0), totSession cpu/real = 0:01:49.6/0:16:58.2 (0.1), mem = 2087.6M
GigaOpt Hold Optimizer is used
Starting initialization (fixHold) cpu=0:00:00.0 real=0:00:00.0 totSessionCpu=0:01:50 mem=1990.6M ***
*** BuildHoldData #1 [begin] (opt_design #2) : totSession cpu/real = 0:01:50.1/0:16:58.7 (0.1), mem = 1990.6M
Saving timing graph ...
Done save timing graph
Starting delay calculation for Hold views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=2011.62)
*** Calculating scaling factor for min_timing libraries using the default operating condition of each library.
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2042.21 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2042.21 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.0 real=0:00:00.0 totSessionCpu=0:01:50 mem=2042.2M)

Active hold views:
 bc_analysis
  Dominating endpoints: 0
  Dominating TNS: -0.000

Done building cte hold timing graph (fixHold) cpu=0:00:00.2 real=0:00:01.0 totSessionCpu=0:01:50 mem=2042.2M ***
Done building hold timer [1 node(s), 0 edge(s), 1 view(s)] (fixHold) cpu=0:00:00.2 real=0:00:01.0 totSessionCpu=0:01:50 mem=2042.2M ***
Restoring timing graph ...
AAE_INFO: Resetting and re-constructing cache for AAE clocks ...
Done restore timing graph
Done building cte setup timing graph (fixHold) cpu=0:00:00.4 real=0:00:01.0 totSessionCpu=0:01:50 mem=2042.2M ***

*Info: minBufDelay = 99.6 ps, libStdDelay = 35.9 ps, minBufSize = 18165600 (6.0)
*Info: worst delay setup view: wc_analysis

------------------------------------------------------------------
     Hold Opt Initial Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis
Hold views included:
 bc_analysis

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.071  |  0.071  |  0.281  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+--------------------+---------+---------+---------+
|     Hold mode      |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.009  |  0.305  |  0.009  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
------------------------------------------------------------------
**opt_design ... cpu = 0:00:07, real = 0:00:07, mem = 1944.9M, totSessionCpu=0:01:51 **
*** BuildHoldData #1 [finish] (opt_design #2) : cpu/real = 0:00:00.9/0:00:00.9 (1.0), totSession cpu/real = 0:01:51.0/0:16:59.6 (0.1), mem = 1995.4M
*** HoldOpt #1 [begin] (opt_design #2) : totSession cpu/real = 0:01:51.0/0:16:59.6 (0.1), mem = 1995.4M
*info: Run opt_design holdfix with 1 thread.
Info: 1 clock net  excluded from IPO operation.
*** Hold timing is met. Hold fixing is not needed 
**INFO: total 1 insts, 1 nets marked don't touch
**INFO: total 1 insts, 1 nets marked don't touch DB property
**INFO: total 1 insts, 1 nets unmarked don't touch

*** HoldOpt #1 [finish] (opt_design #2) : cpu/real = 0:00:00.0/0:00:00.0 (0.0), totSession cpu/real = 0:01:51.0/0:16:59.6 (0.1), mem = 2015.5M

Active setup views:
 wc_analysis
  Dominating endpoints: 0
  Dominating TNS: -0.000

Reported timing to dir ./timingReports
**opt_design ... cpu = 0:00:07, real = 0:00:07, mem = 1947.4M, totSessionCpu=0:01:51 **
Saving timing graph ...
Done save timing graph
Starting delay calculation for Hold views
AAE_INFO: opIsDesignInPostRouteState() is 0
#################################################################################
# Design Stage: PreRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC Non-OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Calculate delays in BcWc mode...
Start delay calculation (fullDC) (1 T). (MEM=2015.7)
*** Calculating scaling factor for min_timing libraries using the default operating condition of each library.
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2046.29 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2046.29 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:01.0 totSessionCpu=0:01:51 mem=2046.3M)
Restoring timing graph ...
AAE_INFO: Resetting and re-constructing cache for AAE clocks ...
Done restore timing graph

------------------------------------------------------------------
     opt_design Final Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 
Hold views included:
 bc_analysis

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.071  |  0.071  |  0.281  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+--------------------+---------+---------+---------+
|     Hold mode      |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.009  |  0.305  |  0.009  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
**opt_design ... cpu = 0:00:08, real = 0:00:09, mem = 1986.7M, totSessionCpu=0:01:52 **
*** Finished opt_design ***
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:*                                       0.000 ns          0.071 ns  final
UM: Running design category ...
------------------------------------------------------------
	Current design flip-flop statistics

Single-Bit FF Count          :           17
Multi-Bit FF Count           :            0
Total Bit Count              :           17
Total FF Count               :           17
Bits Per Flop                :        1.000
Total Clock Pin Cap(FF)      :       27.774
Multibit Conversion Ratio(%) :         0.00
------------------------------------------------------------
------------------------------------------------------------
            Multi-bit cell usage statistics

------------------------------------------------------------
============================================================
Sequential Multibit cells usage statistics
------------------------------------------------------------
            Not Merged-bits         Merged-bits     Multibit Conversion %     Bits Per Flop
------------------------------------------------------------
-FlipFlops               17                    0        0.00                    1.00
------------------------------------------------------------

------------------------------------------------------------
Seq_Mbit libcell              Bitwidth        Count
------------------------------------------------------------
Total 0
============================================================
------------------------------------------------------------
Category            Num of Insts Rejected     Reasons
------------------------------------------------------------
------------------------------------------------------------
      flow.cputime  flow.realtime  timing.setup.tns  timing.setup.wns  snapshot
UM:           7.61              9          0.000 ns          0.071 ns  opt_design_postcts_hold
Info: Destroy the CCOpt slew target map.
*** opt_design #2 [finish] : cpu/real = 0:00:07.6/0:00:08.3 (0.9), totSession cpu/real = 0:01:51.7/0:17:00.9 (0.1), mem = 2041.0M
@innovus 2> #WARNING (NRIF-91) Option set_db route_design_top_routing_layer is obsolete. It will continue to work for the current release. To ensure compatibility with future releases, use option set_db design_top_routing_layer instead.
#WARNING (NRIF-90) Option set_db route_design_bottom_routing_layer is obsolete. It will continue to work for the current release. To ensure compatibility with future releases, use option set_db design_bottom_routing_layer instead.
#route_design: cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1903.14 (MB), peak = 2005.32 (MB)
AAE_INFO: Pre Route call back at the beginning of routeDesign
#**INFO: setDesignMode -flowEffort standard
#**INFO: setDesignMode -powerEffort none
#WARNING (NRIG-96) Selected single pass global detail route "-global_detail". Clock eco and post optimizations will not be run. See "man NRIG-96" for more details.
**INFO: User settings:
delaycal_default_net_delay                                   1000ps
delaycal_default_net_load                                    0.5pf
delaycal_enable_high_fanout                                  true
delaycal_ignore_net_load                                     false
delaycal_input_transition_delay                              0.1ps
delaycal_socv_accuracy_mode                                  low
delaycal_use_default_delay_limit                             1000
setAnalysisMode -cts                                         postCTS
setAnalysisMode -skew                                        true
setAnalysisMode -virtualIPO                                  false
setDelayCalMode -engine                                      aae
extract_rc_engine                                            pre_route
route_design_bottom_routing_layer                            1
route_design_detail_end_iteration                            1
route_design_detail_post_route_spread_wire                   1
route_design_detail_post_route_wire_widen_rule               LEFDefaultRouteSpec_gpdk090
route_design_extract_third_party_compatible                  false
route_design_global_exp_timing_driven_std_delay              35.9
route_design_top_routing_layer                               9
route_design_with_si_driven                                  true
route_design_with_timing_driven                              true
setNanoRouteMode -timingEngine                               {}
getAnalysisMode -cts                                         postCTS
getAnalysisMode -skew                                        true
getAnalysisMode -virtualIPO                                  false
getDelayCalMode -engine                                      aae
getPlaceMode -powerDriven                                    false
getPlaceMode -timingDriven                                   true
get_power_analysis_mode -report_power_quiet                  false
getNanoRouteMode -timingEngine                               {}
getAnalysisMode -cts                                         postCTS
getAnalysisMode -skew                                        true
getAnalysisMode -virtualIPO                                  false
#default_rc_corner has no qx tech file defined
#No active RC corner or QRC tech file is missing.
#**INFO: multi-cut via swapping will not be performed after routing.
#**INFO: All auto set options tuned by route_design will be restored to their original settings on command completion.
Begin checking placement ... (start mem=1969.0M, init mem=1969.0M)
*info: Placed = 107           
*info: Unplaced = 0           
Placement Density:49.95%(736/1473)
Placement Density (including fixed std cells):49.95%(736/1473)
Finished check_place (total: cpu=0:00:00.0, real=0:00:00.0; vio checks: cpu=0:00:00.0, real=0:00:00.0; mem=1969.0M)
#WARNING (NRIG-87) Timing file "" not found, resetting timing engine to default for this session.

changeUseClockNetStatus Option :  -noFixedNetWires 
*** Changed status on (0) nets in Clock.
*** End changeUseClockNetStatus (cpu=0:00:00.0, real=0:00:00.0, mem=1969.0M) ***

route_global_detail

#Start route_global_detail on Sat May  9 11:27:12 2026
#
#Generating timing data, please wait...
#115 total nets, 115 already routed, 115 will ignore in trialRoute
**WARN: (IMPPSP-1003):	Found use of 'route_early_global_top_routing_layer'. This will continue to work in this release; however, it is recommended to use 'design_top_routing_layer' instead.
**WARN: (IMPPSP-1003):	Found use of 'route_early_global_bottom_routing_layer'. This will continue to work in this release; however, it is recommended to use 'design_bottom_routing_layer' instead.
**WARN: (IMPPSP-1003):	Found use of 'route_early_global_bottom_routing_layer'. This will continue to work in this release; however, it is recommended to use 'design_bottom_routing_layer' instead.
**WARN: (IMPPSP-1003):	Found use of 'route_early_global_top_routing_layer'. This will continue to work in this release; however, it is recommended to use 'design_top_routing_layer' instead.
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
#Dump tif for version 2.1
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2007.2 CPU=0:00:00.0 REAL=0:00:00.0)

#Generating timing data took: cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1828.82 (MB), peak = 2005.32 (MB)
#Done generating timing data.
#WARNING (NRIG-1303) The congestion map does not match the GCELL grid. Clearing the map.
#Invoke dbWirePreImport deleteTR=1 convert_unrouted=0 selected_only=0 (nr_selected_net=0)
#num needed restored net=0
#need_extraction net=0 (total=147)
#WARNING (NRDB-2005) SPECIAL_NET Vdd has special wires but no definitions for instance pins or top level pins. This will cause routability problems later.
#WARNING (NRDB-2005) SPECIAL_NET Vss has special wires but no definitions for instance pins or top level pins. This will cause routability problems later.
#Start reading timing information from file .timing_file_27825.tif.gz ...
#Read in timing information for 19 ports, 107 instances from timing file .timing_file_27825.tif.gz.
#NanoRoute Version 21.15-s110_1 NR220912-2004/21_15-UB
#Total number of trivial nets (e.g. < 2 pins) = 32 (skipped).
#Total number of routable nets = 115.
#Total number of nets in the design = 147.
#115 routable nets do not have any wires.
#115 nets will be global routed.
#Start routing data preparation on Sat May  9 11:27:13 2026
#
#Minimum voltage of a net in the design = 0.000.
#Maximum voltage of a net in the design = 0.900.
#Voltage range [0.000 - 0.900] has 144 nets.
#Voltage range [0.000 - 0.000] has 2 nets.
#Voltage range [0.900 - 0.900] has 1 net.
#Build and mark too close pins for the same net.
#Rebuild pin access data for design.
#Initial pin access analysis.
#Detail pin access analysis.
# Metal1       H   Track-Pitch = 0.29000    Line-2-Via Pitch = 0.25500
# Metal2       V   Track-Pitch = 0.29000    Line-2-Via Pitch = 0.28500
# Metal3       H   Track-Pitch = 0.29000    Line-2-Via Pitch = 0.28500
# Metal4       V   Track-Pitch = 0.29000    Line-2-Via Pitch = 0.28500
# Metal5       H   Track-Pitch = 0.29000    Line-2-Via Pitch = 0.28500
# Metal6       V   Track-Pitch = 0.29000    Line-2-Via Pitch = 0.28500
# Metal7       H   Track-Pitch = 0.29000    Line-2-Via Pitch = 0.28500
# Metal8       V   Track-Pitch = 0.87000    Line-2-Via Pitch = 0.85000
# Metal9       H   Track-Pitch = 0.87000    Line-2-Via Pitch = 0.85000
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1835.89 (MB), peak = 2005.32 (MB)
#Regenerating Ggrids automatically.
#Auto generating G-grids with size=15 tracks, using layer Metal3's pitch = 0.29000.
#Using automatically generated G-grids.
#(check_and_prepare_match_target_file) no match_target_file in constraint. quit
#Done routing data preparation.
#cpu time = 00:00:01, elapsed time = 00:00:01, memory = 1845.34 (MB), peak = 2005.32 (MB)
#
#Finished routing data preparation on Sat May  9 11:27:13 2026
#
#Cpu time = 00:00:01
#Elapsed time = 00:00:01
#Increased memory = 15.42 (MB)
#Total memory = 1845.34 (MB)
#Peak memory = 2005.32 (MB)
#
#
#Start global routing on Sat May  9 11:27:13 2026
#
#
#Start global routing initialization on Sat May  9 11:27:13 2026
#
#Number of eco nets is 0
#
#Start global routing data preparation on Sat May  9 11:27:13 2026
#
#Start routing resource analysis on Sat May  9 11:27:13 2026
#
#Routing resource analysis is done on Sat May  9 11:27:13 2026
#
#  Resource Analysis:
#
#               Routing  #Avail      #Track     #Total     %Gcell
#  Layer      Direction   Track     Blocked      Gcell    Blocked
#  --------------------------------------------------------------
#  Metal1         H          96          66         132    31.82%
#  Metal2         V         174           1         132     0.00%
#  Metal3         H         161           1         132     0.00%
#  Metal4         V         174           1         132     0.00%
#  Metal5         H         162           0         132     0.00%
#  Metal6         V         175           0         132     0.00%
#  Metal7         H         162           0         132     0.00%
#  Metal8         V          34          23         132     8.33%
#  Metal9         H          29          24         132    18.18%
#  --------------------------------------------------------------
#  Total                   1168      14.17%        1188     6.48%
#
#
#
#
#Global routing data preparation is done on Sat May  9 11:27:13 2026
#
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1845.64 (MB), peak = 2005.32 (MB)
#
#
#Global routing initialization is done on Sat May  9 11:27:13 2026
#
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1845.64 (MB), peak = 2005.32 (MB)
#
#start global routing iteration 1...
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1849.56 (MB), peak = 2005.32 (MB)
#
#start global routing iteration 2...
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1849.56 (MB), peak = 2005.32 (MB)
#
#
#Total number of trivial nets (e.g. < 2 pins) = 32 (skipped).
#Total number of routable nets = 115.
#Total number of nets in the design = 147.
#
#115 routable nets have routed wires.
#
#Routed nets constraints summary:
#-----------------------------
#        Rules   Unconstrained  
#-----------------------------
#      Default             115  
#-----------------------------
#        Total             115  
#-----------------------------
#
#Routing constraints summary of the whole design:
#-----------------------------
#        Rules   Unconstrained  
#-----------------------------
#      Default             115  
#-----------------------------
#        Total             115  
#-----------------------------
#
#
#  Congestion Analysis: (blocked Gcells are excluded)
#
#                 OverCon       OverCon       OverCon          
#                  #Gcell        #Gcell        #Gcell    %Gcell
#     Layer           (1)           (2)           (3)   OverCon
#  ------------------------------------------------------------
#  Metal1        0(0.00%)      0(0.00%)      0(0.00%)   (0.00%)
#  Metal2        0(0.00%)      0(0.00%)      1(0.76%)   (0.76%)
#  Metal3        0(0.00%)      0(0.00%)      0(0.00%)   (0.00%)
#  Metal4        0(0.00%)      0(0.00%)      0(0.00%)   (0.00%)
#  Metal5        0(0.00%)      0(0.00%)      0(0.00%)   (0.00%)
#  Metal6        0(0.00%)      0(0.00%)      0(0.00%)   (0.00%)
#  Metal7        0(0.00%)      0(0.00%)      0(0.00%)   (0.00%)
#  Metal8        0(0.00%)      0(0.00%)      0(0.00%)   (0.00%)
#  Metal9        0(0.00%)      0(0.00%)      0(0.00%)   (0.00%)
#  ------------------------------------------------------------
#     Total      0(0.00%)      0(0.00%)      1(0.09%)   (0.09%)
#
#  The worst congested Gcell overcon (routing demand over resource in number of tracks) = 3
#  Overflow after GR: 0.00% H + 0.09% V
#
#Hotspot report including placement blocked areas
[hotspot] +----------------+-------------------+-------------------+-------------------------------------+
[hotspot] |      layer     |    max hotspot    |   total hotspot   |            hotspot bbox             |
[hotspot] +----------------+-------------------+-------------------+-------------------------------------+
[hotspot] |   Metal1(H)    |              0.00 |              0.00 |   (none)                            |
[hotspot] |   Metal2(V)    |              0.00 |              0.00 |   (none)                            |
[hotspot] |   Metal3(H)    |              0.00 |              0.00 |   (none)                            |
[hotspot] |   Metal4(V)    |              0.00 |              0.00 |   (none)                            |
[hotspot] |   Metal5(H)    |              0.00 |              0.00 |   (none)                            |
[hotspot] |   Metal6(V)    |              0.00 |              0.00 |   (none)                            |
[hotspot] |   Metal7(H)    |              0.00 |              0.00 |   (none)                            |
[hotspot] |   Metal8(V)    |              0.00 |              0.00 |   (none)                            |
[hotspot] |   Metal9(H)    |              0.00 |              0.00 |   (none)                            |
[hotspot] +----------------+-------------------+-------------------+-------------------------------------+
[hotspot] |      worst     |              0.00 |              0.00 |                                     |
[hotspot] +----------------+-------------------+-------------------+-------------------------------------+
[hotspot] |   all layers   |              0.00 |              0.00 |                                     |
[hotspot] +----------------+-------------------+-------------------+-------------------------------------+
Local HotSpot Analysis (blockage included) (3d): normalized congestion max/total hotspot area = 0.00/0.00 (area is in unit of 4 std-cell row bins)
#Complete Global Routing.
#Total wire length = 1397 um.
#Total half perimeter of net bounding box = 1420 um.
#Total wire length on LAYER Metal1 = 9 um.
#Total wire length on LAYER Metal2 = 707 um.
#Total wire length on LAYER Metal3 = 621 um.
#Total wire length on LAYER Metal4 = 61 um.
#Total wire length on LAYER Metal5 = 0 um.
#Total wire length on LAYER Metal6 = 0 um.
#Total wire length on LAYER Metal7 = 0 um.
#Total wire length on LAYER Metal8 = 0 um.
#Total wire length on LAYER Metal9 = 0 um.
#Total number of vias = 589
#Up-Via Summary (total 589):
#           
#-----------------------
# Metal1            378
# Metal2            197
# Metal3             14
#-----------------------
#                   589 
#
#Max overcon = 3 tracks.
#Total overcon = 0.09%.
#Worst layer Gcell overcon rate = 0.00%.
#
#Global routing statistics:
#Cpu time = 00:00:00
#Elapsed time = 00:00:00
#Increased memory = 4.25 (MB)
#Total memory = 1849.58 (MB)
#Peak memory = 2005.32 (MB)
#
#Finished global routing on Sat May  9 11:27:13 2026
#
#
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1849.58 (MB), peak = 2005.32 (MB)
#Start Track Assignment.
#Done with 131 horizontal wires in 1 hboxes and 154 vertical wires in 1 hboxes.
#Done with 28 horizontal wires in 1 hboxes and 36 vertical wires in 1 hboxes.
#Done with 1 horizontal wires in 1 hboxes and 1 vertical wires in 1 hboxes.
#
#Track assignment summary:
# layer   (wire length)   (overlap)     (long ovlp)	(with obs/pg/clk)  
#------------------------------------------------------------------------
# Metal1         5.46 	  0.00%  	  0.00% 	  0.00%
# Metal2       696.40 	  0.08%  	  0.00% 	  0.00%
# Metal3       572.50 	  0.15%  	  0.00% 	  0.00%
# Metal4        63.77 	  0.00%  	  0.00% 	  0.00%
# Metal5         0.00 	  0.00%  	  0.00% 	  0.00%
# Metal6         0.00 	  0.00%  	  0.00% 	  0.00%
# Metal7         0.00 	  0.00%  	  0.00% 	  0.00%
# Metal8         0.00 	  0.00%  	  0.00% 	  0.00%
# Metal9         0.00 	  0.00%  	  0.00% 	  0.00%
#------------------------------------------------------------------------
# All        1338.13  	  0.10% 	  0.00% 	  0.00%
#Complete Track Assignment.
#Total wire length = 1312 um.
#Total half perimeter of net bounding box = 1420 um.
#Total wire length on LAYER Metal1 = 5 um.
#Total wire length on LAYER Metal2 = 681 um.
#Total wire length on LAYER Metal3 = 563 um.
#Total wire length on LAYER Metal4 = 63 um.
#Total wire length on LAYER Metal5 = 0 um.
#Total wire length on LAYER Metal6 = 0 um.
#Total wire length on LAYER Metal7 = 0 um.
#Total wire length on LAYER Metal8 = 0 um.
#Total wire length on LAYER Metal9 = 0 um.
#Total number of vias = 589
#Up-Via Summary (total 589):
#           
#-----------------------
# Metal1            378
# Metal2            197
# Metal3             14
#-----------------------
#                   589 
#
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1849.66 (MB), peak = 2005.32 (MB)
#
#Routing data preparation, pin analysis, global routing and track assignment statistics:
#Cpu time = 00:00:01
#Elapsed time = 00:00:01
#Increased memory = 19.75 (MB)
#Total memory = 1849.66 (MB)
#Peak memory = 2005.32 (MB)
#
#Start Detail Routing..
#start initial detail routing ...
#   number of violations = 0
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1857.43 (MB), peak = 2005.32 (MB)
#Complete Detail Routing.
#Total wire length = 1602 um.
#Total half perimeter of net bounding box = 1420 um.
#Total wire length on LAYER Metal1 = 69 um.
#Total wire length on LAYER Metal2 = 793 um.
#Total wire length on LAYER Metal3 = 577 um.
#Total wire length on LAYER Metal4 = 163 um.
#Total wire length on LAYER Metal5 = 0 um.
#Total wire length on LAYER Metal6 = 0 um.
#Total wire length on LAYER Metal7 = 0 um.
#Total wire length on LAYER Metal8 = 0 um.
#Total wire length on LAYER Metal9 = 0 um.
#Total number of vias = 692
#Up-Via Summary (total 692):
#           
#-----------------------
# Metal1            393
# Metal2            255
# Metal3             44
#-----------------------
#                   692 
#
#Total number of DRC violations = 0
#Cpu time = 00:00:00
#Elapsed time = 00:00:00
#Increased memory = 7.77 (MB)
#Total memory = 1857.43 (MB)
#Peak memory = 2005.32 (MB)
#
#Start Post Route wire spreading..
#
#Start DRC checking..
#   number of violations = 0
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1857.13 (MB), peak = 2005.32 (MB)
#CELL_VIEW smart_bgr,init has no DRC violation.
#Total number of DRC violations = 0
#Total number of process antenna violations = 0
#Total number of net violated process antenna rule = 0
#
#Start data preparation for wire spreading...
#
#Data preparation is done on Sat May  9 11:27:14 2026
#
#
#Start Post Route Wire Spread.
#Done with 14 horizontal wires in 1 hboxes and 16 vertical wires in 1 hboxes.
#Complete Post Route Wire Spread.
#
#Total wire length = 1616 um.
#Total half perimeter of net bounding box = 1420 um.
#Total wire length on LAYER Metal1 = 69 um.
#Total wire length on LAYER Metal2 = 797 um.
#Total wire length on LAYER Metal3 = 584 um.
#Total wire length on LAYER Metal4 = 166 um.
#Total wire length on LAYER Metal5 = 0 um.
#Total wire length on LAYER Metal6 = 0 um.
#Total wire length on LAYER Metal7 = 0 um.
#Total wire length on LAYER Metal8 = 0 um.
#Total wire length on LAYER Metal9 = 0 um.
#Total number of vias = 692
#Up-Via Summary (total 692):
#           
#-----------------------
# Metal1            393
# Metal2            255
# Metal3             44
#-----------------------
#                   692 
#
#
#Start DRC checking..
#   number of violations = 0
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1857.40 (MB), peak = 2005.32 (MB)
#CELL_VIEW smart_bgr,init has no DRC violation.
#Total number of DRC violations = 0
#Total number of process antenna violations = 0
#Total number of net violated process antenna rule = 0
#   number of violations = 0
#cpu time = 00:00:00, elapsed time = 00:00:00, memory = 1857.40 (MB), peak = 2005.32 (MB)
#CELL_VIEW smart_bgr,init has no DRC violation.
#Total number of DRC violations = 0
#Total number of process antenna violations = 0
#Total number of net violated process antenna rule = 0
#Post Route wire spread is done.
#Total wire length = 1616 um.
#Total half perimeter of net bounding box = 1420 um.
#Total wire length on LAYER Metal1 = 69 um.
#Total wire length on LAYER Metal2 = 797 um.
#Total wire length on LAYER Metal3 = 584 um.
#Total wire length on LAYER Metal4 = 166 um.
#Total wire length on LAYER Metal5 = 0 um.
#Total wire length on LAYER Metal6 = 0 um.
#Total wire length on LAYER Metal7 = 0 um.
#Total wire length on LAYER Metal8 = 0 um.
#Total wire length on LAYER Metal9 = 0 um.
#Total number of vias = 692
#Up-Via Summary (total 692):
#           
#-----------------------
# Metal1            393
# Metal2            255
# Metal3             44
#-----------------------
#                   692 
#
#route_detail Statistics:
#Cpu time = 00:00:00
#Elapsed time = 00:00:00
#Increased memory = 7.74 (MB)
#Total memory = 1857.40 (MB)
#Peak memory = 2005.32 (MB)
#	no debugging net set
#
#route_global_detail statistics:
#Cpu time = 00:00:01
#Elapsed time = 00:00:01
#Increased memory = -38.54 (MB)
#Total memory = 1864.68 (MB)
#Peak memory = 2005.32 (MB)
#Number of warnings = 3
#Total number of warnings = 7
#Number of fails = 0
#Total number of fails = 0
#Complete route_global_detail on Sat May  9 11:27:14 2026
#
#Default setup view is reset to wc_analysis.
#Default setup view is reset to wc_analysis.
AAE_INFO: Post Route call back at the end of routeDesign
#route_design: cpu time = 00:00:06, elapsed time = 00:00:06, memory = 1857.88 (MB), peak = 2005.32 (MB)
@innovus 2> Switching SI Aware to true by default in postroute mode   
AAE_INFO: switching -siAware from false to true ...
AAE_INFO: The setting is changed from false to true in setDelayCalMode -SIAware

**ERROR: (IMPOPT-7027):	The analysis mode needs to be set to 'OCV' in post route stage for post route timing & optimization. To avoid this message & allow post route steps to proceed set 'set_db timing_analysis_type ocv'. It is also recommended to set 'timing_analysis_cppr both' alongside this to remove clock re-convergence pessimism for both setup and hold modes.

@innovus 2> 
**ERROR: (IMPOPT-7027):	The analysis mode needs to be set to 'OCV' in post route stage for post route timing & optimization. To avoid this message & allow post route steps to proceed set 'set_db timing_analysis_type ocv'. It is also recommended to set 'timing_analysis_cppr both' alongside this to remove clock re-convergence pessimism for both setup and hold modes.

@innovus 2> **INFO (INTERRUPT): One more Ctrl-C to exit Innovus ...

@innovus 2> 
@innovus 2> *** Begin SPECIAL ROUTE on Sat May  9 11:31:48 2026 ***
SPECIAL ROUTE ran on directory: /home/nieece/Desktop/asic_086_113_71
SPECIAL ROUTE ran on machine: Cadence41 (Linux 4.18.0-425.3.1.el8.x86_64 x86_64 2.10Ghz)

Begin option processing ...
srouteConnectPowerBump set to false
routeSelectNet set to "Vdd Vss"
routeSpecial set to true
srouteBlockPin set to "useLef"
srouteBottomLayerLimit set to 1
srouteBottomTargetLayerLimit set to 1
srouteConnectConverterPin set to false
srouteCrossoverViaBottomLayer set to 1
srouteCrossoverViaTopLayer set to 9
srouteFloatingStripeTarget set to "blockring padring ring stripe ringpin blockpin followpin"
srouteFollowCorePinEnd set to 3
srouteJogControl set to "preferWithChanges differentLayer"
srouteNoViaOnWireShape set to "padring ring stripe blockring blockpin coverpin blockwire corewire followpin iowire"
sroutePadPinAllPorts set to true
sroutePreserveExistingRoutes set to true
srouteRoutePowerBarPortOnBothDir set to true
srouteStopBlockPin set to "nearestTarget"
srouteTopLayerLimit set to 9
srouteTopTargetLayerLimit set to 9
End option processing: cpu: 0:00:00, real: 0:00:00, peak: 3408.00 megs.

Reading DB technology information...
Finished reading DB technology information.
Reading floorplan and netlist information...
Finished reading floorplan and netlist information.
Read in 19 layers, 9 routing layers, 1 overlap layer
Read in 2 nondefault rules, 0 used
Read in 487 macros, 31 used
Read in 107 components
  107 core components: 0 unplaced, 107 placed, 0 fixed
Read in 19 physical pins
  19 physical pins: 0 unplaced, 19 placed, 0 fixed
Read in 18 nets
Read in 2 special nets, 2 routed
Read in 19 terminals
2 nets selected.

Begin power routing ...
**WARN: (IMPSR-1253):	Unable to find any standard cell pin connected to the Vdd net.
 Run the connect_global_net command or change the CPF file to ensure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as 'USE POWER' or 'USE GROUND' for the connection.
**WARN: (IMPSR-1254):	Unable to connect the specified objects, since block pins of the Vdd net were not found in the design. Check netlist or change the parameter value to include block pins in the design.
**WARN: (IMPSR-1256):	Unable to find any CORE class pad pin of the Vdd net due to unavailability of the pin or check netlist in the routing area or layer. Change routing area or layer to include the expected pin or check netlist. Alternatively, change port class in the technology file.
Type 'man IMPSR-1256' for more detail.
Cannot find any AREAIO class pad pin of net Vdd. Check net list, or change port class in the technology file, or change option to include pin in given range.
**WARN: (IMPSR-1253):	Unable to find any standard cell pin connected to the Vss net.
 Run the connect_global_net command or change the CPF file to ensure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as 'USE POWER' or 'USE GROUND' for the connection.
**WARN: (IMPSR-1254):	Unable to connect the specified objects, since block pins of the Vss net were not found in the design. Check netlist or change the parameter value to include block pins in the design.
**WARN: (IMPSR-1256):	Unable to find any CORE class pad pin of the Vss net due to unavailability of the pin or check netlist in the routing area or layer. Change routing area or layer to include the expected pin or check netlist. Alternatively, change port class in the technology file.
Type 'man IMPSR-1256' for more detail.
Cannot find any AREAIO class pad pin of net Vss. Check net list, or change port class in the technology file, or change option to include pin in given range.
**WARN: (IMPSR-468):	Cannot find any standard cell pin connected to net Vdd.
Use set_db route_special_core_pin_reference_macro <standard cell> to specify a reference macro for followpin connection, or run connect_global_net command or change CPF file to make sure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as "USE POWER" or "USE GROUND".
**WARN: (IMPSR-468):	Cannot find any standard cell pin connected to net Vdd.
Use set_db route_special_core_pin_reference_macro <standard cell> to specify a reference macro for followpin connection, or run connect_global_net command or change CPF file to make sure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as "USE POWER" or "USE GROUND".
**WARN: (IMPSR-468):	Cannot find any standard cell pin connected to net Vss.
Use set_db route_special_core_pin_reference_macro <standard cell> to specify a reference macro for followpin connection, or run connect_global_net command or change CPF file to make sure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as "USE POWER" or "USE GROUND".
**WARN: (IMPSR-468):	Cannot find any standard cell pin connected to net Vss.
Use set_db route_special_core_pin_reference_macro <standard cell> to specify a reference macro for followpin connection, or run connect_global_net command or change CPF file to make sure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as "USE POWER" or "USE GROUND".
**WARN: (IMPSR-468):	Cannot find any standard cell pin connected to net Vdd.
Use set_db route_special_core_pin_reference_macro <standard cell> to specify a reference macro for followpin connection, or run connect_global_net command or change CPF file to make sure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as "USE POWER" or "USE GROUND".
**WARN: (IMPSR-468):	Cannot find any standard cell pin connected to net Vss.
Use set_db route_special_core_pin_reference_macro <standard cell> to specify a reference macro for followpin connection, or run connect_global_net command or change CPF file to make sure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as "USE POWER" or "USE GROUND".
**WARN: (IMPSR-468):	Cannot find any standard cell pin connected to net Vdd.
Use set_db route_special_core_pin_reference_macro <standard cell> to specify a reference macro for followpin connection, or run connect_global_net command or change CPF file to make sure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as "USE POWER" or "USE GROUND".
CPU time for Vdd FollowPin 0 seconds
**WARN: (IMPSR-468):	Cannot find any standard cell pin connected to net Vss.
Use set_db route_special_core_pin_reference_macro <standard cell> to specify a reference macro for followpin connection, or run connect_global_net command or change CPF file to make sure that the netlist reflects the correct power ground connections. The standard cell pins must be defined as "USE POWER" or "USE GROUND".
CPU time for Vss FollowPin 0 seconds
**WARN: (IMPPP-531):	ViaGen Warning: Due to MINAREA rule violation, viaGen fail to generate via on layer Metal3 at (2.86, 31.44) (3.86, 31.50).
**WARN: (IMPPP-531):	ViaGen Warning: Due to MINAREA rule violation, viaGen fail to generate via on layer Metal3 at (2.86, 31.44) (3.86, 31.50).
**WARN: (IMPPP-531):	ViaGen Warning: Due to MINAREA rule violation, viaGen fail to generate via on layer Metal3 at (3.14, 31.44) (3.86, 31.50).
  Number of IO ports routed: 0
  Number of Block ports routed: 0
  Number of Stripe ports routed: 0
  Number of Core ports routed: 26
  Number of Pad ports routed: 0
  Number of Power Bump ports routed: 0
  Number of Followpin connections: 13
End power routing: cpu: 0:00:00, real: 0:00:00, peak: 3410.00 megs.



 Begin updating DB with routing results ...
 Updating DB with 19 io pins ...
 Updating DB with 0 via definition ...
route_special created 39 wires.
ViaGen created 175 vias, deleted 0 via to avoid violation.
+--------+----------------+----------------+
|  Layer |     Created    |     Deleted    |
+--------+----------------+----------------+
| Metal1 |       39       |       NA       |
|  Via1  |       25       |        0       |
|  Via2  |       25       |        0       |
|  Via3  |       25       |        0       |
|  Via4  |       25       |        0       |
|  Via5  |       25       |        0       |
|  Via6  |       25       |        0       |
|  Via7  |       25       |        0       |
+--------+----------------+----------------+

**ERROR: (IMPOPT-7027):	The analysis mode needs to be set to 'OCV' in post route stage for post route timing & optimization. To avoid this message & allow post route steps to proceed set 'set_db timing_analysis_type ocv'. It is also recommended to set 'timing_analysis_cppr both' alongside this to remove clock re-convergence pessimism for both setup and hold modes.

@innovus 2> 
@innovus 2> set_db timing_analysis_type ocv   
1 ocv
@innovus 3> timing_analysis_cppr both
invalid command name "timing_analysis_cppr"
@innovus 4> set_db timing_analysis_cppr both
1 both
@innovus 5> *** time_design #6 [begin] : totSession cpu/real = 0:02:47.6/0:29:16.6 (0.1), mem = 1891.3M
 Reset EOS DB
Ignoring AAE DB Resetting ...
Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'post_route' at effort level 'low' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
post_route (extract_rc_effort_level low) RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
**WARN: (IMPEXT-3032):	Because the cap table file was not provided, it will be created internally with the following process info:
* Layer Id             : 1 - M1
      Thickness        : 0.3
      Min Width        : 0.12
      Layer Dielectric : 4.1
* Layer Id             : 2 - M2
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 3 - M3
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 4 - M4
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 5 - M5
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 6 - M6
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 7 - M7
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 8 - M8
      Thickness        : 1
      Min Width        : 0.44
      Layer Dielectric : 4.1
* Layer Id             : 9 - M9
      Thickness        : 1
      Min Width        : 0.44
      Layer Dielectric : 4.1
extractDetailRC Option : -outfile /tmp/genus_temp_26972_Cadence41_nieece_c8yQdY/innovus_temp_27825_Cadence41_nieece_yRQWnt/smart_bgr_27825_RA2045.rcdb.d  -basic
RC Mode: PostRoute extract_rc_effort_level low [Basic CapTable, LEF Resistances]
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Coupling Cap. Scaling Factor : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
Initializing multi-corner resistance tables ...
Checking LVS Completed (CPU Time= 0:00:00.0  MEM= 1891.3M)
Extracted 10.1124% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 20.1226% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 30.1328% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 40.143% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 50.1532% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 60.1634% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 70.1736% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 80.1839% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 90.1941% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Extracted 100% (CPU Time= 0:00:00.0  MEM= 1913.3M)
Number of Extracted Resistors     : 1742
Number of Extracted Ground Cap.   : 1772
Number of Extracted Coupling Cap. : 3028
Filtering XCap in 'relativeOnly' mode using values relative_c_threshold=0.03 and total_c_threshold=5fF.
Checking LVS Completed (CPU Time= 0:00:00.0  MEM= 1908.0M)
PostRoute (extract_rc_effort_level low) RC Extraction DONE (CPU Time: 0:00:00.2  Real Time: 0:00:01.0  MEM: 1914.027M)
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 1
AAE_INFO: deleting AAE DB due to opIsDesignInPostRouteState() is changed ...
AAE DB initialization (MEM=1921.57 CPU=0:00:00.0 REAL=0:00:00.0) 
AAE_INFO: resetNetProps viewIdx 0 
Starting SI iteration 1 using Infinite Timing Windows
#################################################################################
# Design Stage: PostRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC OCV 
# Parasitics Mode: SPEF/RCDB 
# Signoff Settings: SI On 
#################################################################################
AAE_INFO: 1 threads acquired from CTE.
Start delay calculation (fullDC) (1 T). (MEM=1921.57)
Initializing multi-corner resistance tables ...
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
AAE_INFO-618: Total number of nets in the design is 147,  78.2 percent of the nets selected for SI analysis
End delay calculation. (MEM=2017.49 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2017.49 CPU=0:00:00.0 REAL=0:00:00.0)
Loading CTE timing window with TwFlowType 0...(CPU = 0:00:00.0, REAL = 0:00:00.0, MEM = 2017.5M)
Add other clocks and setupCteToAAEClockMapping during iter 1
Loading CTE timing window is completed (CPU = 0:00:00.0, REAL = 0:00:00.0, MEM = 2017.5M)
Starting SI iteration 2
Start delay calculation (fullDC) (1 T). (MEM=1964.61)
Glitch Analysis: View wc_analysis -- Total Number of Nets Skipped = 0. 
Glitch Analysis: View wc_analysis -- Total Number of Nets Analyzed = 115. 
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
AAE_INFO-618: Total number of nets in the design is 147,  7.5 percent of the nets selected for SI analysis
End delay calculation. (MEM=2011.31 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2011.31 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.3 real=0:00:00.0 totSessionCpu=0:02:48 mem=2019.3M)

------------------------------------------------------------------
         time_design Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.024  |  0.024  |  0.232  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
------------------------------------------------------------------
Reported timing to dir timingReports
Total CPU time: 0.57 sec
Total Real time: 2.0 sec
Total Memory Usage: 1969.652344 Mbytes
Reset AAE Options
*** time_design #6 [finish] : cpu/real = 0:00:00.6/0:00:01.4 (0.4), totSession cpu/real = 0:02:48.1/0:29:18.0 (0.1), mem = 1969.7M
@innovus 5> *** time_design #7 [begin] : totSession cpu/real = 0:02:51.7/0:30:09.0 (0.1), mem = 1976.4M
 Reset EOS DB
Ignoring AAE DB Resetting ...
Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'post_route' at effort level 'low' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
post_route (extract_rc_effort_level low) RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
**WARN: (IMPEXT-3032):	Because the cap table file was not provided, it will be created internally with the following process info:
* Layer Id             : 1 - M1
      Thickness        : 0.3
      Min Width        : 0.12
      Layer Dielectric : 4.1
* Layer Id             : 2 - M2
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 3 - M3
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 4 - M4
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 5 - M5
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 6 - M6
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 7 - M7
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 8 - M8
      Thickness        : 1
      Min Width        : 0.44
      Layer Dielectric : 4.1
* Layer Id             : 9 - M9
      Thickness        : 1
      Min Width        : 0.44
      Layer Dielectric : 4.1
extractDetailRC Option : -outfile /tmp/genus_temp_26972_Cadence41_nieece_c8yQdY/innovus_temp_27825_Cadence41_nieece_yRQWnt/smart_bgr_27825_RA2045.rcdb.d -maxResLength 200  -basic
RC Mode: PostRoute extract_rc_effort_level low [Basic CapTable, LEF Resistances]
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Coupling Cap. Scaling Factor : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
Initializing multi-corner resistance tables ...
Checking LVS Completed (CPU Time= 0:00:00.0  MEM= 1976.4M)
Extracted 10.1124% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 20.1226% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 30.1328% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 40.143% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 50.1532% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 60.1634% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 70.1736% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 80.1839% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 90.1941% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Extracted 100% (CPU Time= 0:00:00.0  MEM= 1988.4M)
Number of Extracted Resistors     : 1742
Number of Extracted Ground Cap.   : 1772
Number of Extracted Coupling Cap. : 3028
Filtering XCap in 'relativeOnly' mode using values relative_c_threshold=0.03 and total_c_threshold=5fF.
Checking LVS Completed (CPU Time= 0:00:00.0  MEM= 1998.4M)
PostRoute (extract_rc_effort_level low) RC Extraction DONE (CPU Time: 0:00:00.2  Real Time: 0:00:00.0  MEM: 2002.449M)
Starting delay calculation for Hold views
AAE_INFO: opIsDesignInPostRouteState() is 1
AAE_INFO: resetNetProps viewIdx 1 
Starting SI iteration 1 using Infinite Timing Windows
#################################################################################
# Design Stage: PostRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC OCV 
# Parasitics Mode: SPEF/RCDB 
# Signoff Settings: SI On 
#################################################################################
AAE_INFO: 1 threads acquired from CTE.
Start delay calculation (fullDC) (1 T). (MEM=1941.01)
*** Calculating scaling factor for min_timing libraries using the default operating condition of each library.
Initializing multi-corner resistance tables ...
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
AAE_INFO-618: Total number of nets in the design is 147,  78.2 percent of the nets selected for SI analysis
End delay calculation. (MEM=2004.84 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2004.84 CPU=0:00:00.0 REAL=0:00:00.0)
Loading CTE timing window with TwFlowType 0...(CPU = 0:00:00.0, REAL = 0:00:00.0, MEM = 2012.8M)
Add other clocks and setupCteToAAEClockMapping during iter 1
Loading CTE timing window is completed (CPU = 0:00:00.0, REAL = 0:00:00.0, MEM = 2012.8M)
Starting SI iteration 2
Start delay calculation (fullDC) (1 T). (MEM=1968.96)
Glitch Analysis: View bc_analysis -- Total Number of Nets Skipped = 0. 
Glitch Analysis: View bc_analysis -- Total Number of Nets Analyzed = 115. 
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
AAE_INFO-618: Total number of nets in the design is 147,  0.7 percent of the nets selected for SI analysis
End delay calculation. (MEM=2011.14 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2011.14 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.2 real=0:00:00.0 totSessionCpu=0:02:52 mem=2019.1M)

------------------------------------------------------------------
         time_design Summary
------------------------------------------------------------------

Hold views included:
 bc_analysis 

+--------------------+---------+---------+---------+
|     Hold mode      |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.016  |  0.305  |  0.016  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

Density: 49.949%
------------------------------------------------------------------
Reported timing to dir timingReports
Total CPU time: 0.56 sec
Total Real time: 1.0 sec
Total Memory Usage: 1943.433594 Mbytes
Reset AAE Options
*** time_design #7 [finish] : cpu/real = 0:00:00.6/0:00:00.7 (0.7), totSession cpu/real = 0:02:52.3/0:30:09.8 (0.1), mem = 1943.4M
@innovus 5> *** time_design #8 [begin] : totSession cpu/real = 0:02:57.0/0:31:15.9 (0.1), mem = 1950.2M
**WARN: (IMPOPT-7233):	Resetting delaycal_enable_si in pre route mode.
AAE_INFO: switching -siAware from true to false ...
AAE DB initialization (MEM=1921.61 CPU=0:00:00.0 REAL=0:00:00.0) 
AAE_INFO: The setting is changed from true to false in setDelayCalMode -SIAware
 Reset EOS DB
Ignoring AAE DB Resetting ...
Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'post_route' at effort level 'low' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
post_route (extract_rc_effort_level low) RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
**WARN: (IMPEXT-3032):	Because the cap table file was not provided, it will be created internally with the following process info:
* Layer Id             : 1 - M1
      Thickness        : 0.3
      Min Width        : 0.12
      Layer Dielectric : 4.1
* Layer Id             : 2 - M2
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 3 - M3
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 4 - M4
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 5 - M5
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 6 - M6
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 7 - M7
      Thickness        : 0.36
      Min Width        : 0.14
      Layer Dielectric : 4.1
* Layer Id             : 8 - M8
      Thickness        : 1
      Min Width        : 0.44
      Layer Dielectric : 4.1
* Layer Id             : 9 - M9
      Thickness        : 1
      Min Width        : 0.44
      Layer Dielectric : 4.1
extractDetailRC Option : -outfile /tmp/genus_temp_26972_Cadence41_nieece_c8yQdY/innovus_temp_27825_Cadence41_nieece_yRQWnt/smart_bgr_27825_RA2045.rcdb.d -maxResLength 200  -basic
RC Mode: PostRoute extract_rc_effort_level low [Basic CapTable, LEF Resistances]
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Coupling Cap. Scaling Factor : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
Initializing multi-corner resistance tables ...
Checking LVS Completed (CPU Time= 0:00:00.0  MEM= 1921.6M)
Extracted 10.1124% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 20.1226% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 30.1328% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 40.143% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 50.1532% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 60.1634% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 70.1736% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 80.1839% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 90.1941% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Extracted 100% (CPU Time= 0:00:00.0  MEM= 1933.6M)
Number of Extracted Resistors     : 1742
Number of Extracted Ground Cap.   : 1772
Number of Extracted Coupling Cap. : 3028
Filtering XCap in 'relativeOnly' mode using values relative_c_threshold=0.03 and total_c_threshold=5fF.
Checking LVS Completed (CPU Time= 0:00:00.0  MEM= 1941.6M)
PostRoute (extract_rc_effort_level low) RC Extraction DONE (CPU Time: 0:00:00.2  Real Time: 0:00:00.0  MEM: 1945.613M)
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 1
#################################################################################
# Design Stage: PostRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC OCV 
# Parasitics Mode: SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Start delay calculation (fullDC) (1 T). (MEM=1943.61)
*** Calculating scaling factor for max_timing libraries using the default operating condition of each library.
Initializing multi-corner resistance tables ...
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2047.65 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2047.65 CPU=0:00:00.1 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.2 real=0:00:00.0 totSessionCpu=0:02:57 mem=2047.7M)
**WARN: (IMPEXT-3493):	The design extraction status has been reset by set_analysis_view/update_rc_corner or set_db  command. The parasitic data can be regenerated either by extracting the design using the extract_rc command or by loading the SPEF or RCDB file(s). To prevent resetting of the extraction status, avoid changing extraction modes.
Type 'man IMPEXT-3493' for more detail.
Start to check current routing status for nets...
All nets are already routed correctly.
End to check current routing status for nets (mem=1986.7M)
Extraction called for design 'smart_bgr' of instances=107 and nets=147 using extraction engine 'pre_route' .
**WARN: (IMPEXT-3530):	The process node is not set. Use the command set_design_mode -process <process node> prior to extraction for maximum accuracy and optimal automatic threshold setting.
Type 'man IMPEXT-3530' for more detail.
pre_route RC Extraction called for design smart_bgr.
RC Extraction called in multi-corner(1) mode.
**WARN: (IMPEXT-6197):	The Cap table file is not specified. This will result in lower parasitic accuracy when using pre_route extraction or post_route extraction with effort level 'low'. It is recommended to generate the Cap table file using the 'write_cap_table' command and specify it before extraction using 'create_rc_corner/update_rc_corner -cap_table'.
Type 'man IMPEXT-6197' for more detail.
RCMode: PreRoute
      RC Corner Indexes            0   
Capacitance Scaling Factor   : 1.00000 
Resistance Scaling Factor    : 1.00000 
Clock Cap. Scaling Factor    : 1.00000 
Clock Res. Scaling Factor    : 1.00000 
Shrink Factor                : 1.00000
PreRoute extraction is honoring NDR/Shielding/ExtraSpace for clock nets.
Updating RC grid for preRoute extraction ...
Initializing multi-corner resistance tables ...
PreRoute RC Extraction DONE (CPU Time: 0:00:00.0  Real Time: 0:00:00.0  MEM: 1986.652M)
Starting delay calculation for Setup views
AAE_INFO: opIsDesignInPostRouteState() is 1
#################################################################################
# Design Stage: PostRoute
# Design Name: smart_bgr
# Design Mode: 90nm
# Analysis Mode: MMMC OCV 
# Parasitics Mode: No SPEF/RCDB 
# Signoff Settings: SI Off 
#################################################################################
Start delay calculation (fullDC) (1 T). (MEM=1956.96)
Total number of fetched objects 115
AAE_INFO: Total number of nets for which stage creation was skipped for all views 0
End delay calculation. (MEM=2024.39 CPU=0:00:00.0 REAL=0:00:00.0)
End delay calculation (fullDC). (MEM=2024.39 CPU=0:00:00.0 REAL=0:00:00.0)
*** Done Building Timing Graph (cpu=0:00:00.1 real=0:00:00.0 totSessionCpu=0:02:57 mem=2032.4M)

------------------------------------------------------------------
         time_design Summary
------------------------------------------------------------------

Setup views included:
 wc_analysis 

+--------------------+---------+---------+---------+
|     Setup mode     |   all   | reg2reg | default |
+--------------------+---------+---------+---------+
|           WNS (ns):|  0.060  |  0.060  |  0.266  |
|           TNS (ns):|  0.000  |  0.000  |  0.000  |
|    Violating Paths:|    0    |    0    |    0    |
|          All Paths:|   38    |   21    |   36    |
+--------------------+---------+---------+---------+

+----------------+-------------------------------+------------------+
|                |              Real             |       Total      |
|    DRVs        +------------------+------------+------------------|
|                |  Nr nets(terms)  | Worst Vio  |  Nr nets(terms)  |
+----------------+------------------+------------+------------------+
|   max_cap      |      0 (0)       |   0.000    |      0 (0)       |
|   max_tran     |      0 (0)       |   0.000    |      0 (0)       |
|   max_fanout   |      0 (0)       |     0      |      0 (0)       |
|   max_length   |      0 (0)       |     0      |      0 (0)       |
+----------------+------------------+------------+------------------+

Density: 49.949%
Routing Overflow: 0.00% H and 0.00% V
------------------------------------------------------------------
Reported timing to dir timingReports
Total CPU time: 0.58 sec
Total Real time: 1.0 sec
Total Memory Usage: 1982.566406 Mbytes
Reset AAE Options
*** time_design #8 [finish] : cpu/real = 0:00:00.6/0:00:01.4 (0.4), totSession cpu/real = 0:02:57.6/0:31:17.3 (0.1), mem = 1982.6M
@innovus 5> 
@innovus 5> setAnalysisMode -analysisType onChipVariation -cppr both
invalid command name "setAnalysisMode"
@innovus 6> optDesign -postRoute -hold
invalid command name "optDesign"
@innovus 7> optDesign -postRoute -holdTargetSlack 0.0
invalid command name "optDesign"
@innovus 8> opt_Design -postRoute -hold              
invalid command name "opt_Design"
@innovus 9> opt_Design -postRoute -holdTargetSlack 0.0
invalid command name "opt_Design"
@innovus 10> #% Begin save design ... (date=05/09 11:47:09, mem=2059.9M)
% Begin Save ccopt configuration ... (date=05/09 11:47:09, mem=2059.9M)
% End Save ccopt configuration ... (date=05/09 11:47:09, total cpu=0:00:00.0, real=0:00:00.0, peak res=2060.5M, current mem=2060.5M)
% Begin Save netlist data ... (date=05/09 11:47:09, mem=2060.5M)
Writing Binary DB to smart_bgr.dat/smart_bgr.v.bin in single-threaded mode...
% End Save netlist data ... (date=05/09 11:47:09, total cpu=0:00:00.0, real=0:00:00.0, peak res=2061.0M, current mem=2061.0M)
Saving symbol-table file ...
Saving congestion map file smart_bgr.dat/smart_bgr.route.congmap.gz ...
% Begin Save AAE data ... (date=05/09 11:47:09, mem=2061.0M)
Saving AAE Data ...
% End Save AAE data ... (date=05/09 11:47:09, total cpu=0:00:00.0, real=0:00:00.0, peak res=2061.0M, current mem=2061.0M)
Saving preference file smart_bgr.dat/gui.pref.tcl ...
Saving mode setting ...
Saving root attributes to be loaded post write_db ...
Saving global file ...
Saving root attributes to be loaded previous write_db ...
% Begin Save floorplan data ... (date=05/09 11:47:09, mem=2067.2M)
Saving floorplan file ...
% End Save floorplan data ... (date=05/09 11:47:10, total cpu=0:00:00.0, real=0:00:01.0, peak res=2067.3M, current mem=2067.3M)
Saving Drc markers ...
... 1 markers are saved ...
... 0 geometry drc markers are saved ...
... 0 antenna drc markers are saved ...
% Begin Save placement data ... (date=05/09 11:47:10, mem=2067.3M)
** Saving stdCellPlacement_binary (version# 2) ...
Save Adaptive View Pruning View Names to Binary file
% End Save placement data ... (date=05/09 11:47:10, total cpu=0:00:00.0, real=0:00:00.0, peak res=2067.6M, current mem=2067.6M)
% Begin Save routing data ... (date=05/09 11:47:10, mem=2067.6M)
Saving route file ...
*** Completed saveRoute (cpu=0:00:00.0 real=0:00:00.0 mem=1989.3M) ***
% End Save routing data ... (date=05/09 11:47:10, total cpu=0:00:00.0, real=0:00:00.0, peak res=2067.7M, current mem=2067.7M)
Saving property file smart_bgr.dat/smart_bgr.prop
*** Completed saveProperty (cpu=0:00:00.0 real=0:00:00.0 mem=1992.3M) ***
#Saving pin access data to file smart_bgr.dat/smart_bgr.apa ...
#
% Begin Save power constraints data ... (date=05/09 11:47:10, mem=2068.8M)
% End Save power constraints data ... (date=05/09 11:47:10, total cpu=0:00:00.0, real=0:00:00.0, peak res=2068.8M, current mem=2068.8M)
Generated self-contained design smart_bgr.dat
#% End save design ... (date=05/09 11:47:10, total cpu=0:00:00.7, real=0:00:01.0, peak res=2097.8M, current mem=2071.5M)
*** Message Summary: 0 warning(s), 0 error(s)

#% Begin save design ... (date=05/09 11:48:26, mem=2072.3M)
% Begin Save ccopt configuration ... (date=05/09 11:48:26, mem=2072.3M)
% End Save ccopt configuration ... (date=05/09 11:48:26, total cpu=0:00:00.0, real=0:00:00.0, peak res=2072.3M, current mem=2072.3M)
% Begin Save netlist data ... (date=05/09 11:48:26, mem=2072.3M)
Writing Binary DB to smart_bgr.dat.tmp/smart_bgr.v.bin in single-threaded mode...
% End Save netlist data ... (date=05/09 11:48:26, total cpu=0:00:00.0, real=0:00:00.0, peak res=2072.3M, current mem=2072.3M)
Saving symbol-table file ...
Saving congestion map file smart_bgr.dat.tmp/smart_bgr.route.congmap.gz ...
% Begin Save AAE data ... (date=05/09 11:48:26, mem=2072.3M)
Saving AAE Data ...
% End Save AAE data ... (date=05/09 11:48:26, total cpu=0:00:00.0, real=0:00:00.0, peak res=2072.3M, current mem=2072.3M)
Saving preference file smart_bgr.dat.tmp/gui.pref.tcl ...
Saving mode setting ...
Saving root attributes to be loaded post write_db ...
Saving global file ...
Saving root attributes to be loaded previous write_db ...
% Begin Save floorplan data ... (date=05/09 11:48:27, mem=2072.7M)
Saving floorplan file ...
% End Save floorplan data ... (date=05/09 11:48:27, total cpu=0:00:00.0, real=0:00:00.0, peak res=2072.7M, current mem=2072.7M)
Saving Drc markers ...
... 1 markers are saved ...
... 0 geometry drc markers are saved ...
... 0 antenna drc markers are saved ...
% Begin Save placement data ... (date=05/09 11:48:27, mem=2072.7M)
** Saving stdCellPlacement_binary (version# 2) ...
Save Adaptive View Pruning View Names to Binary file
% End Save placement data ... (date=05/09 11:48:27, total cpu=0:00:00.0, real=0:00:00.0, peak res=2072.7M, current mem=2072.7M)
% Begin Save routing data ... (date=05/09 11:48:27, mem=2072.7M)
Saving route file ...
*** Completed saveRoute (cpu=0:00:00.0 real=0:00:00.0 mem=2035.0M) ***
% End Save routing data ... (date=05/09 11:48:27, total cpu=0:00:00.0, real=0:00:00.0, peak res=2072.7M, current mem=2072.7M)
Saving property file smart_bgr.dat.tmp/smart_bgr.prop
*** Completed saveProperty (cpu=0:00:00.0 real=0:00:00.0 mem=2038.0M) ***
#Saving pin access data to file smart_bgr.dat.tmp/smart_bgr.apa ...
#
% Begin Save power constraints data ... (date=05/09 11:48:27, mem=2072.7M)
% End Save power constraints data ... (date=05/09 11:48:27, total cpu=0:00:00.0, real=0:00:00.0, peak res=2072.7M, current mem=2072.7M)
Generated self-contained design smart_bgr.dat.tmp
#% End save design ... (date=05/09 11:48:27, total cpu=0:00:00.7, real=0:00:01.0, peak res=2103.5M, current mem=2072.7M)
*** Message Summary: 0 warning(s), 0 error(s)

Writing Netlist "smart_bgr_net.v" ...
@innovus 10> #% Begin save design ... (date=05/09 11:51:14, mem=2075.6M)
% Begin Save ccopt configuration ... (date=05/09 11:51:14, mem=2075.6M)
% End Save ccopt configuration ... (date=05/09 11:51:14, total cpu=0:00:00.0, real=0:00:00.0, peak res=2075.6M, current mem=2075.6M)
% Begin Save netlist data ... (date=05/09 11:51:14, mem=2075.6M)
Writing Binary DB to ../../4NI23EC018/smart_bgrrrr.enc.dat/smart_bgr.v.bin in single-threaded mode...
% End Save netlist data ... (date=05/09 11:51:14, total cpu=0:00:00.0, real=0:00:00.0, peak res=2075.6M, current mem=2075.6M)
Saving symbol-table file ...
Saving congestion map file ../../4NI23EC018/smart_bgrrrr.enc.dat/smart_bgr.route.congmap.gz ...
% Begin Save AAE data ... (date=05/09 11:51:14, mem=2075.6M)
Saving AAE Data ...
% End Save AAE data ... (date=05/09 11:51:14, total cpu=0:00:00.0, real=0:00:00.0, peak res=2075.6M, current mem=2075.6M)
Saving preference file ../../4NI23EC018/smart_bgrrrr.enc.dat/gui.pref.tcl ...
Saving mode setting ...
Saving root attributes to be loaded post write_db ...
Saving global file ...
Saving root attributes to be loaded previous write_db ...
% Begin Save floorplan data ... (date=05/09 11:51:14, mem=2076.0M)
Saving floorplan file ...
% End Save floorplan data ... (date=05/09 11:51:14, total cpu=0:00:00.0, real=0:00:00.0, peak res=2076.0M, current mem=2076.0M)
Saving Drc markers ...
... 1 markers are saved ...
... 0 geometry drc markers are saved ...
... 0 antenna drc markers are saved ...
% Begin Save placement data ... (date=05/09 11:51:15, mem=2076.0M)
** Saving stdCellPlacement_binary (version# 2) ...
Save Adaptive View Pruning View Names to Binary file
% End Save placement data ... (date=05/09 11:51:15, total cpu=0:00:00.0, real=0:00:00.0, peak res=2076.0M, current mem=2076.0M)
% Begin Save routing data ... (date=05/09 11:51:15, mem=2076.0M)
Saving route file ...
*** Completed saveRoute (cpu=0:00:00.0 real=0:00:00.0 mem=2037.7M) ***
% End Save routing data ... (date=05/09 11:51:15, total cpu=0:00:00.0, real=0:00:00.0, peak res=2076.0M, current mem=2076.0M)
Saving property file ../../4NI23EC018/smart_bgrrrr.enc.dat/smart_bgr.prop
*** Completed saveProperty (cpu=0:00:00.0 real=0:00:00.0 mem=2040.7M) ***
#Saving pin access data to file ../../4NI23EC018/smart_bgrrrr.enc.dat/smart_bgr.apa ...
#
% Begin Save power constraints data ... (date=05/09 11:51:15, mem=2076.0M)
% End Save power constraints data ... (date=05/09 11:51:15, total cpu=0:00:00.0, real=0:00:00.0, peak res=2076.0M, current mem=2076.0M)
Generated self-contained design smart_bgrrrr.enc.dat
#% End save design ... (date=05/09 11:51:15, total cpu=0:00:00.7, real=0:00:01.0, peak res=2106.8M, current mem=2076.0M)
*** Message Summary: 0 warning(s), 0 error(s)

Parse flat map file...
Writing GDSII file ...
	****** db unit per micron = 2000 ******
	****** output gds2 file unit per micron = 2000 ******
	****** unit scaling factor = 1 ******
Output for instance
Output for bump
Output for physical terminals
Output for logical terminals
Output for regular nets
Output for special nets and metal fills
Output for via structure generation total number 13
Statistics for GDS generated (version 3)
----------------------------------------
Stream Out Layer Mapping Information:
GDS Layer Number          GDS Layer Name
----------------------------------------
    191                             COMP
    192                          DIEAREA
    181                           Metal9
    179                           Metal9
    178                           Metal9
    177                           Metal9
    176                           Metal9
    175                             Via8
    174                             Via8
    170                             Via8
    160                           Metal8
    158                           Metal8
    157                           Metal8
    156                           Metal8
    155                           Metal8
    154                             Via7
    153                             Via7
    149                             Via7
    139                           Metal7
    137                           Metal7
    136                           Metal7
    135                           Metal7
    134                           Metal7
    133                             Via6
    132                             Via6
    131                             Via6
    130                             Via6
    129                             Via6
    128                             Via6
    127                             Via6
    122                           Metal6
    121                           Metal6
    120                           Metal6
    119                           Metal6
    118                           Metal6
    53                            Metal3
    52                            Metal3
    185                           Metal9
    48                              Via2
    29                            Metal2
    180                           Metal9
    47                              Via2
    182                           Metal9
    44                              Via2
    43                              Via2
    172                             Via8
    38                            Metal2
    95                            Metal5
    36                            Metal2
    93                            Metal5
    112                             Via5
    55                            Metal3
    113                           Metal6
    32                            Metal2
    54                            Metal3
    31                            Metal2
    107                             Via5
    30                            Metal2
    49                              Via2
    106                             Via5
    33                            Metal2
    109                             Via5
    10                            Metal1
    86                              Via4
    50                            Metal3
    69                              Via3
    143                           Metal7
    6                               Cont
    169                             Via8
    35                            Metal2
    8                             Metal1
    164                           Metal8
    27                              Via1
    141                           Metal7
    3                               Cont
    51                            Metal3
    70                              Via3
    7                               Cont
    64                              Via3
    173                             Via8
    34                            Metal2
    92                            Metal5
    111                             Via5
    11                            Metal1
    142                           Metal7
    4                               Cont
    9                             Metal1
    28                              Via1
    85                              Via4
    138                           Metal7
    5                               Cont
    12                            Metal1
    88                              Via4
    183                           Metal9
    45                              Via2
    22                              Via1
    152                             Via7
    13                            Metal1
    71                            Metal4
    90                              Via4
    184                           Metal9
    46                              Via2
    161                           Metal8
    23                              Via1
    171                             Via8
    37                            Metal2
    94                            Metal5
    148                             Via7
    14                            Metal1
    15                            Metal1
    72                            Metal4
    91                              Via4
    150                             Via7
    16                            Metal1
    73                            Metal4
    159                           Metal8
    26                              Via1
    151                             Via7
    17                            Metal1
    74                            Metal4
    1                               Cont
    162                           Metal8
    24                              Via1
    140                           Metal7
    2                               Cont
    163                           Metal8
    25                              Via1
    56                            Metal3
    57                            Metal3
    114                           Metal6
    58                            Metal3
    115                           Metal6
    59                            Metal3
    116                           Metal6
    65                              Via3
    66                              Via3
    67                              Via3
    68                              Via3
    75                            Metal4
    76                            Metal4
    77                            Metal4
    78                            Metal4
    79                            Metal4
    80                            Metal4
    87                              Via4
    89                              Via4
    96                            Metal5
    97                            Metal5
    98                            Metal5
    99                            Metal5
    100                           Metal5
    101                           Metal5
    108                             Via5
    110                             Via5
    117                           Metal6
    189                           Metal9
    188                           Metal9
    187                           Metal9
    186                           Metal9
    168                           Metal8
    167                           Metal8
    166                           Metal8
    165                           Metal8
    147                           Metal7
    146                           Metal7
    145                           Metal7
    144                           Metal7
    63                            Metal3
    62                            Metal3
    39                            Metal2
    105                           Metal5
    103                           Metal5
    123                           Metal6
    42                            Metal2
    41                            Metal2
    40                            Metal2
    20                            Metal1
    60                            Metal3
    18                            Metal1
    61                            Metal3
    102                           Metal5
    21                            Metal1
    19                            Metal1
    81                            Metal4
    104                           Metal5
    82                            Metal4
    83                            Metal4
    84                            Metal4
    124                           Metal6
    125                           Metal6
    126                           Metal6


Stream Out Information Processed for GDS version 3:
Units: 2000 DBU

Object                             Count
----------------------------------------
Instances                            107

Ports/Pins                            19
    metal layer Metal2                11
    metal layer Metal3                 7
    metal layer Metal4                 1

Nets                                1050
    metal layer Metal1                79
    metal layer Metal2               642
    metal layer Metal3               278
    metal layer Metal4                51

    Via Instances                    692

Special Nets                          63
    metal layer Metal1                39
    metal layer Metal8                12
    metal layer Metal9                12

    Via Instances                    247

Metal Fills                            0

    Via Instances                      0

Metal FillOPCs                         0

    Via Instances                      0

Metal FillDRCs                         0

    Via Instances                      0

Text                                 136
    metal layer Metal1                 8
    metal layer Metal2                87
    metal layer Metal3                38
    metal layer Metal4                 1
    metal layer Metal8                 2


Blockages                              0


Custom Text                            0


Custom Box                             0

Trim Metal                             0

######Streamout is finished!
@innovus 10> 

