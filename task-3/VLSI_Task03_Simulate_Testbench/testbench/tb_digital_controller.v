`timescale 1ns/1ps
module tb_digital_controller;
reg reset, enable, input_a, input_b;
wire output_y;
integer r,e,a,b,errors=0,count=0;
reg expected_y;
digital_controller dut(.reset(reset),.enable(enable),.input_a(input_a),.input_b(input_b),.output_y(output_y));
initial begin
  $dumpfile("results/controller_waveform.vcd");
  $dumpvars(0,tb_digital_controller);
  $display("TEST RESET ENABLE A B EXPECTED OBSERVED STATUS");
  for(r=0;r<2;r=r+1)
  for(e=0;e<2;e=e+1)
  for(a=0;a<2;a=a+1)
  for(b=0;b<2;b=b+1) begin
    reset=r; enable=e; input_a=a; input_b=b;
    expected_y=(!r)&e&a&b;
    #10; count=count+1;
    if(output_y !== expected_y) begin
      errors=errors+1;
      $display("%0d %0d %0d %0d %0d %0d %0d FAIL",count,r,e,a,b,expected_y,output_y);
    end else $display("%0d %0d %0d %0d %0d %0d %0d PASS",count,r,e,a,b,expected_y,output_y);
  end
  $display("SUMMARY: %0d tests, %0d failures",count,errors);
  if(errors==0) $display("ALL TESTS PASSED");
  $finish;
end
endmodule
