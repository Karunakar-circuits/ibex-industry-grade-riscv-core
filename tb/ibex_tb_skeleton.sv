// Testbench planning skeleton. This is deliberately not a drop-in Ibex testbench:
// use the exact interfaces, packages, and test infrastructure from your selected
// upstream Ibex revision.
module ibex_tb_skeleton;
  timeunit 1ns;
  timeprecision 1ps;

  bit clk = 0;
  bit rst_n = 0;
  always #5ns clk = ~clk;

  initial begin
    repeat (5) @(posedge clk);
    rst_n <= 1'b1;
    // TODO: instantiate the upstream Ibex top and connect instruction/data
    // memory agents using the upstream testbench conventions.
    // TODO: load a known-good ELF/hex test image.
    // TODO: compare retired instructions / architectural state against a
    // reference model or expected signature.
    repeat (20) @(posedge clk);
    $display("Skeleton timing/reset sequence completed; CPU not instantiated.");
    $finish;
  end
endmodule
