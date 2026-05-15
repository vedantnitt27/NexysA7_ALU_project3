`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/13/2026 11:08:26 AM
// Design Name: 
// Module Name: ALU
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


module ALU(

    input  clk,

    input  [3:0] a,
    input  [3:0] b,
    input  [1:0] sel,
    
    output [3:0] t1,
    output [3:0] t2,
    output [1:0] t3,

    output reg [3:0] y,
    output reg carry,
    output reg zero,
    
    output reg [2:0]compare,
    
    output [6:0]seg,   //segment display
    output [7:0]an     //display choice

);

assign t1 = a;
assign t2 = b;
assign t3 = sel;

seven_segment B1 (.store({carry,a,b,y}),.seg(seg),.an(an),.clk(clk));

always @(*) begin

    case(sel)
        2'b00:{carry,y} = a + b;

        2'b01: {carry,y} = a - b;

        2'b10: begin
            y = a & b;
            carry = 0;
        end

        2'b11: begin
            y = a | b;
            carry = 0;
        end

    endcase

    // ZERO FLAG
    if(y == 4'b0000)
        zero = 1'b1;
    else
        zero = 1'b0;
        
    // COMPARATOR LOGIC
    if(a > b)
        compare = 3'b001;   //blue

    else if(a < b)
        compare = 3'b010;   //green

    else
        compare = 3'b100;   //red 

end

endmodule
