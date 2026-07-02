`timescale 1ns / 1ps

module FIR_tb;
//(input clk,input rst, input signed [W1-1:0] x_in, input [W6-1:0] c_in, input x_done, output signed [W5-1:0] y_out );
reg clk;
reg rst;
reg signed [8:0] x_in;
reg [8:0] c_in;
reg x_done;
wire signed [11:0] y_out;
FIR_Filter F1 (clk,rst,x_in,c_in,x_done,y_out);
always #10 clk <= ~clk;
initial begin
clk = 0;
x_done = 0;
rst = 1;
#20;
rst = 0;
x_in = 0;
#20;
c_in = 1;
#20;
c_in = 13;
#20;
c_in = 42;
#20;
c_in = 71;
#20;
c_in = 71;
#20;
c_in = 42;
#20;
c_in = 13;
#20;
c_in = 1;
#20;
x_done = 1;
x_in = 255;
#20;
x_in = 0;
#200;
$finish;
end
endmodule
