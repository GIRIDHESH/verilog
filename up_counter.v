`timescale 1ns/1ps

module up_counter(clk,rst,count,enable);
  input clk,rst,enable;
  output reg [3:0]count;
  always @ (posedge clk) begin
    if(~rst) 
      count <= 4'b0;
    else if (enable) begin
      if (count == 4'd15)
        count <= 4'b0;
      else
        count <= count + 4'b1;
    end
  end
endmodule
module counter_tb;
  reg clk,rst,enable;
  wire [3:0]count;
  up_counter up_cnt(.clk(clk),.rst(rst),.count(count),.enable(enable));
  initial begin
   $monitor("time=%0t clk=%b rst=%b enable=%b count=%d",$time,clk,rst,enable,count);
   $dumpfile("dump.vcd");
   $dumpvars(0, counter_tb);
    rst = 0; enable = 0;
  #100 rst = 1; enable = 0;
  #100 rst = 1; enable = 1;
  #100 rst = 0; enable = 1;
  #100000 $finish(0);
  end
  initial clk = 0;
  always #10 clk = ~clk;
  
endmodule



