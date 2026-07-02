`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Institute: Jamia Millia Islamia
// Engineer: 
// 
// Create Date: 18.06.2026 10:49:42
// Design Name: FIR Filter
// Module Name: FIR_Filter
// Project Name: 
// Target Devices: PYNQ-Z2
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module FIR_Filter #(parameter W1 = 9, //Input data width
W2 = 8, //No. of Taps
W3 = 18, // Product length
W4 = 20, //Adder length, W1+W6+Log_2(W2) -1
W5 = 12, // Output Width
W6 = 9)  //Coefficeint bit width) //Quantized output width
(input clk,input rst, input signed [W1-1:0] x_in, input [W6-1:0] c_in, input x_done, output signed [W5-1:0] y_out );

reg signed [W6-1:0] c [0:W2-1]; //coefficient array
reg signed [W3-1:0] p [0:W2-1]; //Product array
reg signed [W4-1:0] a [0:W2-1]; //Adder array
reg signed [W1-1:0] x;
wire signed [W4-1:0] y;
integer c_l;
integer l1;
integer l2;
integer l3;
always @(posedge clk)
    begin : Coefficient 
     if(rst) begin
     for(l3 = 0; l3<=W1-1; l3 = l3+1) begin
     x[l3] <= 0;
     end
    end
     else begin
       if(!x_done) begin
         for( c_l = W2-1; c_l>0; c_l = c_l-1) begin
          if(c_l == W2-1) begin 
            c[c_l] <= c_in;
            c[c_l-1] <= c[c_l];
           end
           else begin
            c[c_l-1] <= c[c_l];
            end
           end
          end
         else begin
           x <= x_in;
         end
 end
end


integer s_l;

always @(posedge clk)
   begin: SOP
    if(rst) begin
   for(l2 = 0; l2<=W2-1;l2 = l2+1) begin
   a[l2] <= 0;
   end
  end
  else begin
   a[W2-1] <= p[W2-1];
   for (s_l = 0; s_l < W2-1; s_l = s_l + 1) begin
        a[s_l] <= p[s_l] + a[s_l+1];
    end
   end
 end

assign y = a[0];

integer k;
     always @(posedge clk) 
      begin: Multiply
        if(rst) begin
          for(l1 = 0; l1<=W2-1;l1 = l1+1) begin
           p [l1] <= 0;
         end
      end
     else begin
         for (k=0; k<=W2-1; k= k+1) begin
             p[k] <= x * c[k];
         end
     end
   end
assign y_out = y[W4-1:W4-W5];

endmodule
