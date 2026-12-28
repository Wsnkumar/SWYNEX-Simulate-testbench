module digital_controller(input wire reset, enable, input_a, input_b, output wire output_y);
assign output_y = (~reset) & enable & input_a & input_b;
endmodule
