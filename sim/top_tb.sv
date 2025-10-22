`timescale 1ns/1ps
import uvm_pkg::*;
import riscv_uvm_pkg::*;

module top_tb;
  // Clock/Reset
  bit clk = 0;
  always #5 clk = ~clk; // 100 MHz

  clk_rst_if clkif(clk);
  wb_if      wbif(clk);

  // Program selection
  string program_hex;
  initial begin
    if (!$value$plusargs("PROGRAM=%s", program_hex)) program_hex = "sim/program.hex";
  end

  // DUT + adapter
  dut_adapter u_adapt (
    .clk        (clk),
    .rst_n      (clkif.rst_n),
    .program_hex(program_hex),
    .wb         (wbif)
  );

  // Reset sequencing
  initial begin
    clkif.rst_n = 0;
    repeat (10) @(posedge clk);
    clkif.rst_n = 1;
  end

  // Hook virtual interfaces
  initial begin
    uvm_config_db#(virtual wb_if)::set(null, "*", "wb_vif", wbif);
    run_test("riscv_base_test");
  end

endmodule
