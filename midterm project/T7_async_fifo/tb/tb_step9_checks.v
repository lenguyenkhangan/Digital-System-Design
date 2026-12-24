// ============================================================================
// tb_step9_checks.v  -  Step 9: do the assertions really fire?
//   Drives the checkers with correct signals first (no rule may fire), then breaks
//   one rule at a time. Each broken signal must make its own rule fail.
// ============================================================================
`timescale 1ns/1ps
module tb_step9_checks;
    reg c = 1'b0;  always #5 c = ~c;
    reg rst_n = 1'b0;  integer errors = 0, i, e0, fired = 0;
    // ---- FIFO signals ----
    reg winc, wfull, waf, rinc, rempty, rae;  reg [4:0] wg, wl, rg, rl;
    fifo_checks #(.AW(4), .QUIET(1)) f (.wclk(c), .wrst_n(rst_n), .winc(winc), .wfull(wfull), .walmost_full(waf), .wgray(wg), .wlevel(wl),
        .rclk(c), .rrst_n(rst_n), .rinc(rinc), .rempty(rempty), .ralmost_empty(rae), .rgray(rg), .rlevel(rl));
    // ---- APB signals ----
    reg sel, en, wr, rdy, err;  reg [11:0] ad;  reg [31:0] wd, rd;  reg [3:0] st;
    apb_checks #(.QUIET(1)) a (.PCLK(c), .PRESETn(rst_n), .PSEL(sel), .PENABLE(en), .PWRITE(wr), .PREADY(rdy), .PSLVERR(err),
        .PADDR(ad), .PWDATA(wd), .PRDATA(rd), .PSTRB(st));
    task idle; begin
        winc = 0; wfull = 0; waf = 0; wg = 0; wl = 0; rinc = 0; rempty = 1; rae = 1; rg = 0; rl = 0;
        sel = 0; en = 0; wr = 0; rdy = 1; err = 0; ad = 0; wd = 0; rd = 0; st = 0;
    end endtask
    task t; @(negedge c); endtask
    task expect_f(input integer k); begin
        if (f.e[k] == e0) begin errors = errors + 1; $display("  FAIL  F%0d did not fire", k); end
        else begin fired = fired + 1; $display("  ok  F%0d fires", k); end
        idle; rst_n = 0; t; rst_n = 1; t; end endtask
    task expect_a(input integer k); begin
        if (a.e[k] == e0) begin errors = errors + 1; $display("  FAIL  A%0d did not fire", k); end
        else begin fired = fired + 1; $display("  ok  A%0d fires", k); end
        idle; rst_n = 0; t; rst_n = 1; t; end endtask
    task setup(input w); begin sel = 1; en = 0; wr = w; st = w ? 4'hF : 4'h0; t; end endtask
    initial begin
        idle; t; t; rst_n = 1; t;
        $display("--- correct signals: no rule may fire");
        wg = 1; t; wg = 3; wl = 16; wfull = 1; waf = 1; winc = 1; t; t; t;          // 1-bit steps, full and blocked
        rg = 1; rl = 5; rempty = 0; rae = 0; t; idle; rst_n = 0; t; rst_n = 1; rinc = 1; t; t;
        rinc = 0; setup(1); en = 1; rdy = 0; t; t; rdy = 1; t; sel = 0; en = 0; t;    // write with wait states
        setup(0); en = 1; err = 1; t; err = 0; sel = 0; en = 0; t; t;                 // read with an error
        if (f.fails + a.fails != 0) begin errors = errors + 1; $display("  FAIL  %0d false alarms", f.fails + a.fails); end
        else $display("  ok  0 false alarms");
        $display("--- one broken rule at a time");
        e0 = f.e[1];  wg = 5'b00011; t; t;                         expect_f(1);
        e0 = f.e[2];  wl = 17; waf = 1; t;                         expect_f(2);
        e0 = f.e[3];  wl = 16; waf = 1; wfull = 0; t;              expect_f(3);
        e0 = f.e[4];  wl = 16; waf = 1; wfull = 1; winc = 1; t; wg = 1; t;  expect_f(4);
        e0 = f.e[5];  rg = 5'b00110; t; t;                         expect_f(5);
        e0 = f.e[6];  rl = 17; rempty = 0; rae = 0; t;             expect_f(6);
        e0 = f.e[7];  rl = 3; rae = 0; rempty = 1; t;              expect_f(7);
        e0 = f.e[8];  rinc = 1; t; rg = 1; t;                      expect_f(8);
        e0 = f.e[9];  wl = 14; waf = 0; t;                         expect_f(9);
        e0 = f.e[10]; rl = 2; rempty = 0; rae = 0; t;              expect_f(10);
        e0 = a.e[1];  sel = 0; en = 1; t;                          expect_a(1);
        e0 = a.e[2];  setup(1); t;                                 expect_a(2);
        e0 = a.e[3];  setup(1); en = 1; rdy = 0; t; ad = 12'h4; t; expect_a(3);
        e0 = a.e[4];  setup(1); en = 1; t; t;                      expect_a(4);
        e0 = a.e[5];  setup(0); en = 1; st = 4'hF; t;              expect_a(5);
        e0 = a.e[6];  setup(1); en = 1; rdy = 1'bx; t;             expect_a(6);
        e0 = a.e[7];  setup(0); en = 1; rd = 32'hx; t;             expect_a(7);
        e0 = a.e[8];  err = 1; t;                                  expect_a(8);
        $display("    %0d of 18 rules fired", fired);
        if (errors == 0) $display("*** STEP 9 PASS ***"); else $display("*** STEP 9 FAIL : %0d error(s) ***", errors);
        $finish;
    end
endmodule
