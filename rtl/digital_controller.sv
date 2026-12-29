// Reconstructed baseline from supplied Task 03 truth table.
// Assumption: active-high reset forces output low.
module digital_controller(input logic reset, enable, input_a, input_b,
                          output logic output_y);
  assign output_y = (~reset) & enable & input_a & input_b;
endmodule
