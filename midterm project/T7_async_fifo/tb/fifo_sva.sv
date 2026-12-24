// ============================================================================
// fifo_sva.sv  -  Assertions for the asynchronous FIFO (one block per clock domain)
// Passive checker; connect it to the internal pointers of async_fifo (see tb_step5_random.v).
// ============================================================================
module fifo_sva #(parameter AW = 4) (
    input logic          wclk, wrst_n, winc, wfull,
    input logic [AW:0]   wgray, wlevel,
    input logic          rclk, rrst_n, rinc, rempty,
    input logic [AW:0]   rgray, rlevel
);
    localparam DEPTH = 1 << AW;
    // ---- write domain ----
    a_wgray_1bit : assert property (@(posedge wclk) disable iff (!wrst_n) $countones(wgray ^ $past(wgray)) <= 1)
        else $error("FIFO: write Gray pointer changed more than one bit");
    a_wlevel_max : assert property (@(posedge wclk) disable iff (!wrst_n) wlevel <= DEPTH)
        else $error("FIFO: wlevel > DEPTH");
    a_full_level : assert property (@(posedge wclk) disable iff (!wrst_n) wfull == (wlevel == DEPTH))
        else $error("FIFO: wfull does not match wlevel");
    a_no_ovf     : assert property (@(posedge wclk) disable iff (!wrst_n) winc && wfull |=> $stable(wgray))
        else $error("FIFO: write pointer moved while full");
    // ---- read domain ----
    a_rgray_1bit : assert property (@(posedge rclk) disable iff (!rrst_n) $countones(rgray ^ $past(rgray)) <= 1)
        else $error("FIFO: read Gray pointer changed more than one bit");
    a_rlevel_max : assert property (@(posedge rclk) disable iff (!rrst_n) rlevel <= DEPTH)
        else $error("FIFO: rlevel > DEPTH");
    a_empty_lvl  : assert property (@(posedge rclk) disable iff (!rrst_n) rempty == (rlevel == 0))
        else $error("FIFO: rempty does not match rlevel");
    a_no_unf     : assert property (@(posedge rclk) disable iff (!rrst_n) rinc && rempty |=> $stable(rgray))
        else $error("FIFO: read pointer moved while empty");
    // ---- coverage ----
    c_full       : cover property (@(posedge wclk) wfull);
    c_push_full  : cover property (@(posedge wclk) winc && wfull);
    c_empty_pop  : cover property (@(posedge rclk) rinc && rempty);
endmodule
