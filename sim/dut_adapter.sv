`timescale 1ns/1ps
// DUT adapter that connects your RISC-V processor RTL to the UVM wb_if.
// It exposes PC, instruction, register writeback info, and loads a program into InstMem.

module dut_adapter
(
  input  logic  clk,
  input  logic  rst_n,
  input  string program_hex,  // path to hex file, e.g. "sim/program.hex"
  wb_if         wb
);

  // =====================================================
  // Instantiate the DUT
  // =====================================================
  processor u_dut (
    .clk   (clk),
    .reset (~rst_n),
    .Result()        // unused; we track writes via wb_if instead
  );

  // =====================================================
  // Program load: point to the internal InstMem memory array
  // =====================================================
  initial begin
    string img;
    if (program_hex.len() > 0)
      img = program_hex;
    else if (!$value$plusargs("PROGRAM=%s", img))
      img = "sim/program.hex";

    $display("[dut_adapter] Loading program image: %0s", img);
    $readmemh(img, u_dut.datapath.instr_mem.memory);
  end

  // =====================================================
  // WRITEBACK/TRACE TAPS
  // =====================================================
  // Directly match your RTL signal hierarchy.
  wire        wb_we_sig    = u_dut.datapath.reg_write;          // from processor → Datapath port
  wire [4:0]  wb_rd_sig    = u_dut.datapath.rd_rg_wrt_wire;     // instruction[11:7]
  wire [31:0] wb_wdata_sig = u_dut.datapath.WriteBack_Data;     // result written to RegFile
  wire [31:0] wb_instr_sig = u_dut.datapath.instruction;        // current instruction

  // Datapath PC is 8 bits; zero-extend to 32 bits
  logic [31:0] wb_pc_sig;
  assign wb_pc_sig = {24'b0, u_dut.datapath.PC};

  // =====================================================
  // Drive UVM interface
  // =====================================================
  assign wb.wb_we    = wb_we_sig;
  assign wb.wb_rd    = wb_rd_sig;
  assign wb.wb_wdata = wb_wdata_sig;
  assign wb.wb_pc    = wb_pc_sig;
  assign wb.wb_instr = wb_instr_sig;

endmodule
