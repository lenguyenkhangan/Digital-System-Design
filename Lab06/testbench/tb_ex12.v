// tb_ex12: self-checking testbench for the Lab 12 CPU (multicycle MIPS + bne) in ex12.v
//   DUT = mips_dbg + mem_dbg taken from the FPGA file ex12.v (the exact logic on the board)
//   same checks as tb_top: PC at every FETCH, every register / memory write, cycles of every
//   instruction, final registers and memory, against the golden model asm.py
//   files read from the run directory: memfile.dat cpu_expected.tv cpu_regs.tv cpu_mem.tv
//   +cov prints the FSM coverage report of mips_monitor12
module tb_ex12;
  reg         clk, reset;
  wire [31:0] writedata, adr, readdata;
  wire        memwrite;
  wire [31:0] d_pc, d_instr, d_aluout, d_rd, d_mem;
  wire [3:0]  d_state;
  reg  [79:0] trace [0:1023];
  reg  [31:0] regs  [0:31];
  reg  [63:0] mdata [0:63];
  reg  [31:0] e_pc, e_data;
  reg  [3:0]  e_kind, e_cyc;
  reg  [7:0]  e_addr;
  integer n = 0, errors = 0, k, ncyc = 0, nwr = 0, total = 0;

  mips_dbg cpu (.clk(clk), .reset(reset), .adr(adr), .writedata(writedata), .memwrite(memwrite),
                .readdata(readdata), .dbg_ra(5'd0), .dbg_pc(d_pc), .dbg_instr(d_instr),
                .dbg_aluout(d_aluout), .dbg_rd(d_rd), .dbg_state(d_state));
  mem_dbg  mem (.clk(clk), .we(memwrite), .a(adr), .wd(writedata), .rd(readdata),
                .dbg_a(6'd0), .dbg_rd(d_mem));
  mips_monitor12 mon (clk, reset, cpu.md.state, cpu.dp.pc, cpu.dp.instr,
                      cpu.pcen, cpu.irwrite, cpu.regwrite, memwrite,
                      cpu.branch, cpu.bne, cpu.zero);

  initial begin
    for (k = 0; k < 1024; k = k + 1) trace[k] = 80'bx;
    for (k = 0; k < 64; k = k + 1)   mdata[k] = 64'bx;
    $readmemh("cpu_expected.tv", trace);
    $readmemh("cpu_regs.tv", regs);
    $readmemh("cpu_mem.tv", mdata);
    reset = 1;
    #1;                                                   // after the initial block of mem_dbg:
    for (k = 0; k < 64; k = k + 1) mem.RAM[k] = 32'h0;    // load the program under test
    $readmemh("memfile.dat", mem.RAM);
    #21; reset = 0;
  end
  always begin clk = 1; #5; clk = 0; #5; end

  always @(negedge clk) if (!reset) begin
    if (cpu.md.state === 4'd0) begin
      if (n > 0) end_of_instruction;
      if (trace[n][0] === 1'bx) final_checks;
      {e_pc, e_kind, e_addr, e_data, e_cyc} = trace[n];
      if (cpu.dp.pc !== e_pc) begin
        $display("ERROR instr %0d: pc=%h expected %h", n, cpu.dp.pc, e_pc); errors = errors + 1;
      end
      n = n + 1; ncyc = 0; nwr = 0;
    end
    ncyc = ncyc + 1; total = total + 1;
    if (total > 20000) begin $display("TIMEOUT"); final_checks; end
    if (cpu.regwrite) begin
      nwr = nwr + 1;
      if (e_kind !== 1 || cpu.dp.writereg !== e_addr[4:0] || cpu.dp.wd3 !== e_data) begin
        $display("ERROR pc %h: reg write $%0d=%h, expected kind %0d $%0d=%h",
                 e_pc, cpu.dp.writereg, cpu.dp.wd3, e_kind, e_addr, e_data);
        errors = errors + 1;
      end
    end
    if (memwrite) begin
      nwr = nwr + 1;
      if (e_kind !== 2 || adr !== e_addr || writedata !== e_data) begin
        $display("ERROR pc %h: mem write [%0d]=%h, expected kind %0d [%0d]=%h",
                 e_pc, adr, writedata, e_kind, e_addr, e_data);
        errors = errors + 1;
      end
    end
  end

  task end_of_instruction;
    begin
      if (ncyc != e_cyc) begin
        $display("ERROR pc %h: %0d cycles, expected %0d", e_pc, ncyc, e_cyc); errors = errors + 1;
      end
      if (nwr != (e_kind != 0)) begin
        $display("ERROR pc %h: %0d writes, expected %0d", e_pc, nwr, e_kind != 0); errors = errors + 1;
      end
    end
  endtask
  task final_checks;
    begin
      for (k = 1; k < 32; k = k + 1)
        if (cpu.dp.rf.rf[k] !== regs[k]) begin
          $display("ERROR: $%0d = %h, expected %h", k, cpu.dp.rf.rf[k], regs[k]); errors = errors + 1;
        end
      for (k = 0; k < 64 && mdata[k][0] !== 1'bx; k = k + 1)
        if (mem.RAM[mdata[k][39:34]] !== mdata[k][31:0]) begin
          $display("ERROR: mem[%0d] = %h, expected %h", mdata[k][63:32],
                   mem.RAM[mdata[k][39:34]], mdata[k][31:0]); errors = errors + 1;
        end
      errors = errors + mon.errors;
      $display("%0d instructions, %0d cycles, CPI = %0d.%03d", n, total, total / n, (total * 1000 / n) % 1000);
      if ($test$plusargs("cov")) mon.report;
      if (errors == 0) $display("0 errors -> PASS: all instructions work");
      else             $display("%0d errors -> FAIL", errors);
      $finish;
    end
  endtask
endmodule
