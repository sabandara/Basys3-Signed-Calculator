`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 07:55:47 PM
// Design Name: 
// Module Name: Segment_selection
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


module Segment_selection(
    input clk,
    input signed[7:0] binnumb,
    output seg0,
    output seg1,
    output seg2,
    output seg3,
    output seg4,
    output seg5,
    output seg6,
    output reg an0,
    output reg an1,
    output reg an2,
    output reg an3,
    output dp

    );

    localparam CLOCK_FREQENCY = 100000000;
    localparam REFRESH_RATE = 1000;
    localparam NUMBER_OF_SEVENSEGMENT_UNIT = 4;
    localparam CLOCK_CYCLES_PER_DIGIT = CLOCK_FREQENCY/(REFRESH_RATE*4);
    localparam REFRESH_COUNTER_WIDTH = $clog2(CLOCK_CYCLES_PER_DIGIT);

    reg [REFRESH_COUNTER_WIDTH-1 :0]reffresh_counter = 0;
    reg [1:0] digit_select = 0;
    reg [3:0] select_digits;


    wire[3:0] once;
    wire[3:0] tence;
    wire[3:0] hundred;
    wire[3:0] thousend;
    wire[3:0] tenthousend;
    wire sbit;

    bin_to_decimal btode_inst(
    .binary_number(binnumb),
    .segment_once(once),
    .segment_tence(tence),
    .segment_hundred(hundred),
    .segment_thousend(thousend),
    .segment_tenthousend(tenthousend),
    .signbit(sbit)
    );

    always @(posedge clk) begin

        if (reffresh_counter == CLOCK_CYCLES_PER_DIGIT-1 ) begin
            reffresh_counter <= 0;
            digit_select <= digit_select + 1'b1;
            
        end
        else begin
            reffresh_counter <= reffresh_counter + 1;
        end
    end

    always @(*) begin
        case (digit_select)
            2'b00: begin
                an0 = 1'b0;
                an1 = 1'b1;
                an2 = 1'b1;
                an3 = 1'b1;
                select_digits = once;
                
            end
            2'b01:begin
                an0 = 1'b1;
                an1 = 1'b0;
                an2 = 1'b1;
                an3 = 1'b1;
                select_digits = tence;
                
            end
            2'b10:begin
                an0 = 1'b1;
                an1 = 1'b1;
                an2 = 1'b0;
                an3 = 1'b1;
                select_digits = hundred;
                
            end
            2'b11: begin
                an0 = 1'b1;
                an1 = 1'b1;
                an2 = 1'b1;
                an3 = 1'b0;
                select_digits = thousend;
                if (sbit) begin
                    select_digits = 4'hA; // Minus sign
                    
                end
                
                else begin
                    select_digits = 4'hF; // Blank
                    
                end 
                
                
            end 
            default: begin
                select_digits =  4'hF;
            end 
        endcase
        
    end

seven_segment_encoding sse_inst(
    .i_binary_number(select_digits),
    .o_Segment_A(seg0),
    .o_Segment_B(seg1),
    .o_Segment_C(seg2),
    .o_Segment_D(seg3),
    .o_Segment_E(seg4),
    .o_Segment_F(seg5),
    .o_Segment_G(seg6));


assign dp = 1'b1;

endmodule
