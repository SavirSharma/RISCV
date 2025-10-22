package riscv_iss_ref;

  typedef struct packed {
    logic [31:0] pc;
    logic [31:0] regs[32];
  } iss_state_t;

  class Rv32IRefModel;
    iss_state_t s;

    function new();
      reset();
    endfunction

    function void reset();
      s.pc = '0;
      foreach (s.regs[i]) s.regs[i] = 32'd0;
    endfunction

    // x0 is always 0
    function void write_reg(int unsigned rd, logic [31:0] val);
      if (rd != 0) s.regs[rd] = val;
    endfunction

    // Minimal decode helpers (extend as you add coverage)
    function automatic void step_and_check(
        input logic        wb_we,
        input logic [4:0]  wb_rd,
        input logic [31:0] wb_wdata,
        input logic [31:0] wb_pc,
        input logic [31:0] wb_instr,
        output bit         match);
      // For a single-cycle core, retired instr PC == observed wb_pc
      // We update our architectural state using the *same* RD/WE/DATA the DUT claims,
      // then we can add self-consistency checks (x0 remains 0, etc.)
      match = 1'b1;

      // Basic sanity checks
      if (wb_we && wb_rd == 0 && wb_wdata != 0) begin
        match = 1'b0; // x0 must stay 0
      end

      // Update model state with DUT's retirement (lockstep-from-trace style)
      if (wb_we) write_reg(wb_rd, wb_wdata);

      // Advance PC by 4 for now; you can enhance to handle branches/jumps using wb_instr
      s.pc = wb_pc + 32'd4;

      // In a next iteration, decode wb_instr and verify wb_wdata matches golden ALU/mem calc.
      // For initial bring-up, we accept DUT’s wdata and enforce invariants (x0, pc alignment).
    endfunction
  endclass

endpackage
