interface wb_if (input bit clk);
  // Writeback + trace taps
  logic        wb_we;     // write-enable to register file
  logic [4:0]  wb_rd;     // destination register
  logic [31:0] wb_wdata;  // data written to rd
  logic [31:0] wb_pc;     // PC of retiring instruction
  logic [31:0] wb_instr;  // retired instruction

  // Sample on posedge
  clocking cb @(posedge clk);
    input wb_we, wb_rd, wb_wdata, wb_pc, wb_instr;
  endclocking
endinterface
