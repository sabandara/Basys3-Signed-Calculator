`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 03:08:21 PM
// Design Name: 
// Module Name: bin_to_decimal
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


module bin_to_decimal(
    input signed [7:0]binary_number,
    output wire[3:0] segment_once,
    output wire[3:0] segment_tence,
    output wire[3:0] segment_hundred,
    output wire[3:0] segment_thousend,
    output wire[3:0] segment_tenthousend,
    output wire signbit
    );
    

    integer j;
    reg sign;
    reg [7:0] abs_binary_number;
    reg [19:0]decimal_num;
    
    

    always @(*) begin
        sign = binary_number[7];
        abs_binary_number = (sign) ? - binary_number: binary_number;
        decimal_num = 20'd0;

        for (j =7 ;j>=0 ;j = j -1 ) begin

            if (decimal_num[3:0] >= 5) begin // once
                decimal_num[3:0] = decimal_num[3:0] + 4'b0011;
            end

            if (decimal_num[7:4] >= 5) begin // 10 
                decimal_num[7:4] = decimal_num[7:4] + 4'b0011; 
            end
            if (decimal_num[11:8] >= 5) begin // 100
                 decimal_num[11:8] = decimal_num[11:8] + 4'b0011;
                
            end
            if (decimal_num[15:12] >= 5) begin //1000
                decimal_num[15:12] = decimal_num[15:12] + 4'b0011;
                
            end

            if (decimal_num[19:16] >=5) begin //10000
                 decimal_num[19:16] = decimal_num[19:16] + 4'b0011;
                
            end

            decimal_num = decimal_num << 1 | abs_binary_number[j];


            
        end
        
    end
    assign segment_once = decimal_num[3:0];
    assign segment_tence = decimal_num[7:4];
    assign segment_hundred = decimal_num[11:8];
    assign segment_thousend = decimal_num[15:12];
    assign segment_tenthousend = decimal_num[19:16];
    assign signbit = sign;

    

endmodule
