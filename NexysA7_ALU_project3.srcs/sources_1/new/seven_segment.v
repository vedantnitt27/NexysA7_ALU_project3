`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/13/2026 10:20:49 PM
// Design Name: 
// Module Name: seven_segment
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


module seven_segment(
    input [12:0] store,
    
    input clk,
    output reg[7:0] an, 
    output reg[6:0] seg
    );
    
    wire [3:0] num [3:0];
    assign num[0] = store[11:8]; //a
    assign num[1] = store[7:4];  //b
    assign num[2] = store[3:0];  //y
    assign num[3] = {{4{3'b0}},store[12]};
    
    
    reg [2:0] select;
    reg [15:0] counter =0;
    
    always @(posedge clk) begin
    
        counter <= counter+1;
        
        if(counter == 50000) begin
            select <= select+1;
            counter <= 0;
        end
    end
    
    always @(*) begin
        an = 8'hFF;
        an[select]=0;
    end

    //7 Segment
    always @(*) begin
        case(num[select])
            4'h0: seg = 7'b1000000;
            4'h1: seg = 7'b1111001;
            4'h2: seg = 7'b0100100;
            4'h3: seg = 7'b0110000;
            4'h4: seg = 7'b0011001;
            4'h5: seg = 7'b0010010;
            4'h6: seg = 7'b0000010;
            4'h7: seg = 7'b1111000;
            4'h8: seg = 7'b0000000;
            4'h9: seg = 7'b0010000;
            
            4'hA: seg = 7'b0001000;
            4'hB: seg = 7'b0000011;
            4'hC: seg = 7'b1000110;
            4'hD: seg = 7'b0100001;
            4'hE: seg = 7'b0000110;
            4'hF: seg = 7'b0001110;
        endcase 
    end
    
endmodule
