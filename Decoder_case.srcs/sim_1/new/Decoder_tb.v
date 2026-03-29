`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.09.2025 11:47:01
// Design Name: 
// Module Name: Decoder_tb
// Project Name: 
// Target Devices: 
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


module Decoder_tb;
reg [1:0]I,EN;
wire [3:0]Y;
Decoder dut (.I(I),.EN(EN),.Y(Y));
initial
begin
I=2'b00;EN=0;
#10 I=2'b01; EN=0;
#10 I=2'b10; EN=0;
#10 I=2'b11; EN=0;
#10 I=2'b00; EN=1;
#10 I=2'b01; EN=1;
#10 I=2'b10; EN=1;
#10 I=2'b11; EN=1;
#10 $finish;
#10 $monitor("time=%0t,I=%0b,EN=%0b,y=50b",$time,I,EN,Y);
end
endmodule
