// Educational assertion examples only. Adapt signal names to the selected Ibex
// revision and bind them to the actual interface before use.
module rvfi_assertions_example #(
  parameter int XLEN = 32
) (
  input logic             clk_i,
  input logic             rst_ni,
  input logic             valid_i,
  input logic [XLEN-1:0]  pc_rdata_i,
  input logic [XLEN-1:0]  pc_wdata_i
);

  // A valid retirement event must not occur while reset is asserted.
  property p_no_valid_during_reset;
    @(posedge clk_i) !rst_ni |-> !valid_i;
  endproperty
  a_no_valid_during_reset: assert property (p_no_valid_during_reset);

  // When an instruction retires, the reported PC values must be word-aligned
  // for the base RV32I configuration without compressed instructions.
  // Revisit this property if C-extension support is enabled.
  property p_retired_pc_aligned;
    @(posedge clk_i) disable iff (!rst_ni)
      valid_i |-> (pc_rdata_i[1:0] == 2'b00 &&
                   pc_wdata_i[1:0] == 2'b00);
  endproperty
  // Keep disabled until connected to the correct retirement/trace interface:
  // a_retired_pc_aligned: assert property (p_retired_pc_aligned);

endmodule
