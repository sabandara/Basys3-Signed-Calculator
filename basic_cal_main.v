`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2026 05:24:00 PM
// Design Name: 
// Module Name: basic_cal_main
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


module basic_cal_main #(parameter NUMBERWIDTH = 7)(
    input Clock,
    input i_pushbtn_add,
    input i_pushbtn_substract,
    input i_pushbtn_Multiplication,
    input i_pushbtn_select,
    input wire [($clog2(NUMBERWIDTH)*2)+1:0] sw,

    output reg signed [($clog2(NUMBERWIDTH))*2+1:0]o_result = 0,
    output wire [($clog2(NUMBERWIDTH)*2)+1:0] leds
    );
    reg signed [$clog2(NUMBERWIDTH):0] first_number ;
    reg signed [$clog2(NUMBERWIDTH):0] second_number ;

    reg signed [($clog2(NUMBERWIDTH))+1:0]state_result;
    reg signed [($clog2(NUMBERWIDTH))*2+1:0]state_result_multi;

    reg flag = 1'b0;
    reg SEFTY_FLAG = 1'b0;
    integer i;

    

    localparam  IDEL            = 3'd0;
    localparam  SELECT          = 3'd1;
    localparam  ADDITION        = 3'd2;
    localparam  SUBSTRCTION     = 3'd3 ;
    localparam  MULTIPLICATION  = 3'd4 ;
    localparam  RESULT          = 3'd5 ;

    reg [2:0] NEXT_STATE = IDEL;


    always @(posedge Clock) begin

        case (NEXT_STATE)
            IDEL: begin
                if (SEFTY_FLAG & i_pushbtn_add) begin
                    NEXT_STATE <= ADDITION;
                    flag <= 0;
                    SEFTY_FLAG <= 0; 
                end

                else if (SEFTY_FLAG & i_pushbtn_substract) begin
                    NEXT_STATE <= SUBSTRCTION;
                    flag <= 0;
                    SEFTY_FLAG <= 0; 
                end

                else if (SEFTY_FLAG & i_pushbtn_Multiplication) begin
                    NEXT_STATE <= MULTIPLICATION;
                    flag <= 1;
                    SEFTY_FLAG <= 0;  
                end

                else if (i_pushbtn_select) begin
                     NEXT_STATE <= SELECT;
                     flag <= 0;
                     SEFTY_FLAG <= 1;  
                end

                else begin
                   NEXT_STATE <= IDEL;
                   /* flag <= 0;
                   SEFTY_FLAG <= 0;  */
                end
            end
            SELECT: begin
                

                for (i = 0; i<$clog2(NUMBERWIDTH) + 1; i = i + 1) begin
                    first_number[i] <= sw[i];
                    second_number[i] <= sw[i+4]; 
                end

                    /* first_number[0] <= sw[0];
                    first_number[1] <= sw[1];
                    first_number[2] <= sw[2];
                    first_number[3] <= sw[3]; */

                    /* second_number[0] <= sw[4];
                    second_number[1] <= sw[5];
                    second_number[2] <= sw[6];
                    second_number[3] <= sw[7]; */

                    NEXT_STATE <= IDEL; 
            end
            ADDITION: begin
                state_result <= first_number + second_number;
         
                    NEXT_STATE <= RESULT;
            end
            SUBSTRCTION: begin
                state_result <= first_number - second_number;
                    NEXT_STATE <= RESULT;
            end
            MULTIPLICATION:begin
                state_result_multi <= first_number * second_number;
                    NEXT_STATE <= RESULT;
            end
            RESULT: begin
                if (flag) begin
                    o_result <= state_result_multi;
                end
                else begin
                    o_result <= state_result;
                end
                NEXT_STATE <= IDEL;
            end
            default: begin
                NEXT_STATE <= IDEL;
            end
        endcase
    end

   /*  assign leds[0] = (sw[0]) ? 1'b1 : 1'b0;
    assign leds[1] = (sw[1]) ? 1'b1 : 1'b0;
    assign leds[2] = (sw[2]) ? 1'b1 : 1'b0;
    assign leds[3] = (sw[3]) ? 1'b1 : 1'b0;
    assign leds[4] = (sw[4]) ? 1'b1 : 1'b0;
    assign leds[5] = (sw[5]) ? 1'b1 : 1'b0;
    assign leds[6] = (sw[6]) ? 1'b1 : 1'b0;
    assign leds[7] = (sw[7]) ? 1'b1 : 1'b0; */

endmodule
