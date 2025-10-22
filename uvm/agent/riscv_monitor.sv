`include "uvm_macros.svh"
import uvm_pkg::*;
import riscv_iss_ref::*;

class riscv_monitor extends uvm_component;
  `uvm_component_utils(riscv_monitor)

  virtual wb_if vif;
  uvm_analysis_port#(uvm_object) ap;

  function new(string name="riscv_monitor", uvm_component parent=null);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    if (!uvm_config_db#(virtual wb_if)::get(this, "", "wb_vif", vif))
      `uvm_fatal("NOVIF","wb_if not set")
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      @(posedge vif.clk);
      // When wb_we is high, publish a retire event object
      if (vif.cb.wb_we) begin
        retire_event ev = new;
        ev.wb_we    = vif.cb.wb_we;
        ev.wb_rd    = vif.cb.wb_rd;
        ev.wb_wdata = vif.cb.wb_wdata;
        ev.wb_pc    = vif.cb.wb_pc;
        ev.wb_instr = vif.cb.wb_instr;
        ap.write(ev);
      end
    end
  endtask

  // Simple event object
  class retire_event extends uvm_object;
    `uvm_object_utils(retire_event)
    rand bit        wb_we;
    rand bit [4:0]  wb_rd;
    rand bit [31:0] wb_wdata, wb_pc, wb_instr;
    function new(string name="retire_event"); super.new(name); endfunction
  endclass

endclass
