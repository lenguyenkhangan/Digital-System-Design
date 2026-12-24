// ============================================================================
// tb_step3_async_fifo.v  -  Step 3: directed tests of the asynchronous FIFO
//   write clock 20 ns, read clock 30 ns (T1-T5), then 7 ns (T6); metastability model on
//   T1 reset state          T2 fill to full: wfull exactly after the 16th push
//   T3 push while full is ignored      T4 drain in order, rempty after the last pop
//   T5 latency of the flags  T6 streaming 300 words with a fast reader
// ============================================================================
`timescale 1ns/1ps
module tb_step3_async_fifo;
    reg wclk = 1'b0;  always #10 wclk = ~wclk;
    reg rclk = 1'b0;  real rhalf = 15.0;  always #(rhalf) rclk = ~rclk;
    reg wrst_n = 1'b0, rrst_n = 1'b0, winc = 1'b0, rinc = 1'b0;  reg [15:0] wdata = 16'h0;
    wire wfull, rempty;  wire [4:0] wlevel, rlevel;  wire [15:0] rdata;
    async_fifo #(.W(16), .AW(4)) dut (.wclk(wclk), .wrst_n(wrst_n), .winc(winc), .wdata(wdata), .wfull(wfull), .wlevel(wlevel),
        .rclk(rclk), .rrst_n(rrst_n), .rinc(rinc), .rdata(rdata), .rempty(rempty), .rlevel(rlevel));
    integer errors = 0, i, n, t0;  reg [15:0] exp_d;
    task push(input [15:0] v); begin @(negedge wclk) begin winc = 1'b1; wdata = v; end @(negedge wclk) winc = 1'b0; end endtask
    task pop_chk(input [15:0] v);
        begin @(negedge rclk);
            if (rempty) begin errors = errors + 1; $display("[%0t] FAIL empty while expecting %h", $time, v); end
            else if (rdata !== v) begin errors = errors + 1; $display("[%0t] FAIL rdata %h, expected %h", $time, rdata, v); end
            rinc = 1'b1; @(negedge rclk) rinc = 1'b0;
        end
    endtask
    initial begin
        $dumpfile("step3.vcd");  $dumpvars(0, tb_step3_async_fifo);
        $display("--- T1 reset");
        #45 wrst_n = 1'b1; rrst_n = 1'b1;
        #1 if (!rempty || wfull || wlevel != 0 || rlevel != 0) begin errors = errors + 1; $display("FAIL reset state"); end
        else $display("[%0t]  ok  rempty = 1, wfull = 0, levels 0", $time);
        $display("--- T2 fill: 16 pushes");
        for (i = 0; i < 16; i = i + 1) begin
            push(16'hA000 + i);
            if (i < 15 && wfull) begin errors = errors + 1; $display("[%0t] FAIL wfull after %0d pushes", $time, i + 1); end
            if (wlevel !== i + 1) begin errors = errors + 1; $display("[%0t] FAIL wlevel %0d after %0d pushes", $time, wlevel, i + 1); end
        end
        if (!wfull) begin errors = errors + 1; $display("[%0t] FAIL not full after 16 pushes", $time); end
        else $display("[%0t]  ok  wfull = 1 and wlevel = 16 right after the 16th push", $time);
        repeat (4) @(posedge rclk); #1;
        if (rlevel !== 16 || rempty) begin errors = errors + 1; $display("[%0t] FAIL read side sees level %0d", $time, rlevel); end
        else $display("[%0t]  ok  read side sees 16 words (after the 2-FF crossing)", $time);
        $display("--- T3 push while full is ignored");
        push(16'hDEAD);
        if (wlevel !== 16) begin errors = errors + 1; $display("FAIL level changed"); end
        $display("--- T4 drain in order");
        for (i = 0; i < 16; i = i + 1) begin
            pop_chk(16'hA000 + i);
            if (i == 0) begin t0 = $time; n = 0; while (wfull) begin @(posedge wclk); n = n + 1; end
                $display("[%0t]  ..  wfull dropped %0d write clocks after the first pop (expected 3..4)", $time, n);
                if (n < 1 || n > 5) begin errors = errors + 1; $display("FAIL full-release latency"); end end
        end
        @(negedge rclk);
        if (!rempty) begin errors = errors + 1; $display("[%0t] FAIL not empty after 16 pops (rdata %h)", $time, rdata); end
        else $display("[%0t]  ok  16 words in order, then rempty = 1 (0xDEAD was not stored)", $time);
        $display("--- T5 empty -> not empty latency");
        push(16'h1234); n = 0;
        while (rempty) begin @(posedge rclk); n = n + 1; end
        $display("[%0t]  ..  rempty dropped %0d read clocks after the push (expected 3..4: 1 write clock + 2 FF + flag register)", $time, n);
        if (n < 2 || n > 4) begin errors = errors + 1; $display("FAIL empty-release latency"); end
        pop_chk(16'h1234);
        $display("--- T6 streaming 300 words, reader 3x faster than the writer");
        rhalf = 3.5;
        fork
            begin for (i = 0; i < 300; i = i + 1) begin @(negedge wclk) begin winc = 1'b1; wdata = i * 7; end
                  while (wfull) @(negedge wclk); end
                  @(negedge wclk) winc = 1'b0; end
            begin exp_d = 0; n = 0;
                  while (n < 300) begin @(negedge rclk); rinc = !rempty;
                      if (!rempty) begin if (rdata !== exp_d) begin errors = errors + 1; if (errors < 10) $display("[%0t] FAIL got %h exp %h", $time, rdata, exp_d); end
                          exp_d = exp_d + 7; n = n + 1; end end
                  @(negedge rclk) rinc = 1'b0; end
        join
        $display("[%0t]  ok  300 words streamed without loss or duplication", $time);
        if (errors == 0) $display("*** STEP 3 PASS ***"); else $display("*** STEP 3 FAIL : %0d error(s) ***", errors);
        $finish;
    end
    initial begin #200000; $display("TIMEOUT - the FIFO never became (not) empty / full  *** FAIL ***"); $finish; end
endmodule
