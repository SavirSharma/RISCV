interface clk_rst_if (input bit clk);
  logic rst_n;
  clocking cb @(posedge clk);
    input rst_n;
  endclocking
endinterface
