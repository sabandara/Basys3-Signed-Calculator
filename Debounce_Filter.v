`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/07/2026 07:12:03 PM
// Design Name: SAMPATH A BANDARA
// Module Name: Debounce_Filter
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


module Debounce_Filter #(parameter DEBOUNCE_LIMIT = 10) (
    input clk,
    input INPUT_BOUNCE_SIG,
    output OUTPUT_DEBOUNCE_SIG
    );

    // now we need to define counter and how much length of bit it requred

    reg [$clog2(DEBOUNCE_LIMIT) - 1 : 0] counter = 0;
    reg  Current_State = 1'b0;

    always @(posedge clk) begin

        if (INPUT_BOUNCE_SIG != Current_State && counter < DEBOUNCE_LIMIT -1) begin
            counter = counter + 1;
            
        end

        else if (counter == DEBOUNCE_LIMIT -1) begin

            counter <= 0;
            Current_State <= INPUT_BOUNCE_SIG;
            
        end

        else begin
            counter <= 0;
        end
        
    end
    assign OUTPUT_DEBOUNCE_SIG  = Current_State;
endmodule
