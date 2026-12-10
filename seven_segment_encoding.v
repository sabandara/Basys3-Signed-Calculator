`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 07:51:29 PM
// Design Name: 
// Module Name: seven_segment_encoding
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


module seven_segment_encoding(
    input [3:0] i_binary_number, // with 4 binary number
    output o_Segment_A,
    output o_Segment_B,
    output o_Segment_C,
    output o_Segment_D,
    output o_Segment_E,
    output o_Segment_F,
    output o_Segment_G

    );
    reg [6:0] r_Binary_Encoding; // 7 bit length variable

    always @(*) begin
        case (i_binary_number)
            4'b0000: r_Binary_Encoding = 7'b0000001; // "0"  
            4'b0001: r_Binary_Encoding = 7'b1001111; // "1" 
            4'b0010: r_Binary_Encoding = 7'b0010010; // "2" 
            4'b0011: r_Binary_Encoding = 7'b0000110; // "3" 
            4'b0100: r_Binary_Encoding = 7'b1001100; // "4" 
            4'b0101: r_Binary_Encoding = 7'b0100100; // "5" 
            4'b0110: r_Binary_Encoding = 7'b0100000; // "6" 
            4'b0111: r_Binary_Encoding = 7'b0001111; // "7" 
            4'b1000: r_Binary_Encoding = 7'b0000000; // "8"  
            4'b1001: r_Binary_Encoding = 7'b0000100; // "9"
            4'hA: r_Binary_Encoding = 7'b1111110; // Minus (-)
            4'hF: r_Binary_Encoding = 7'b1111111; // Blank (OFF)
            
            default: r_Binary_Encoding = 7'b0000001; // "0"
        endcase
        
    end
    assign o_Segment_A = r_Binary_Encoding[6];
    assign o_Segment_B = r_Binary_Encoding[5];
    assign o_Segment_C = r_Binary_Encoding[4];
    assign o_Segment_D = r_Binary_Encoding[3];
    assign o_Segment_E = r_Binary_Encoding[2];
    assign o_Segment_F = r_Binary_Encoding[1];
    assign o_Segment_G = r_Binary_Encoding[0];
endmodule
