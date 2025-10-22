`include "uvm_macros.svh"
import uvm_pkg::*;
import riscv_iss_ref::*;

class riscv_scoreboard extends uvm_component;
  `uvm_component_utils(riscv_scoreboard)

  uvm_analysis_export#(uvm_object) exp;
  uvm_tlm_analysis_fifo#(uvm_object) fifo;
  Rv32IRefModel refm;
  int unsigned retire_count;

  function new(string name="riscv_scoreboard", uvm_component parent=null);
    super.new(name, parent);
    fifo = new("fifo", this);
    exp  = fifo.analysis_export;
    refm = new();
  endfunction

  task run_phase(uvm_phase phase);
    uvm_object obj;
    riscv_monitor::retire_event ev;
    bit match;

    refm.reset();
    forever begin
      fifo.get(obj);
      $cast(ev, obj);

      refm.step_and_check(ev.wb_we, ev.wb_rd, ev.wb_wdata, ev.wb_pc, ev.wb_instr, match);
      retire_count++;

      if (!match)
        `uvm_error("MISMATCH", $sformatf("Mismatch @PC=0x%08x instr=0x%08x rd=%0d wdata=0x%08x",
                    ev.wb_pc, ev.wb_instr, ev.wb_rd, ev.wb_wdata))
    end
  endtask

  function void report_phase(uvm_phase phase);
    `uvm_info("SUMMARY", $sformatf("Total retired: %0d", retire_count), UVM_LOW)
  endfunction
endclass
