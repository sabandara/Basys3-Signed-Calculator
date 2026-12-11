`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 06:34:23 PM
// Design Name: 
// Module Name: LED_CALCULATER_TOP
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


module LED_CALCULATER_TOP(
    input clk,

    input btnC,
    input btnL,
    input btnR,
    input btnU,
    
    input sw0,
    input sw1,
    input sw2,
    input sw3,
    
    input sw7,
    input sw8,
    input sw9,
    input sw10,
    
    output led0,
    output led1,
    output led2,
    output led3,
    
    output led7,
    output led8,
    output led9,
    output led10,

    output seg0,
    output seg1,
    output seg2,
    output seg3,
    output seg4,
    output seg5,
    output seg6,
    output an0,
    output an1,
    output an2,
    output an3,
    output dp


    
    );

    wire dbounce_btnC;
    wire dbounce_btnL;
    wire dbounce_btnR;
    wire dbounce_btnU;

    wire [7:0] SWITCHES;
    wire [7:0] LEDS;
    wire [7:0] OUTPUT_RESULT;

    Debounce_Filter #(.DEBOUNCE_LIMIT(10)) btn_inst_C(
    .clk(clk),
    .INPUT_BOUNCE_SIG(btnC),
    .OUTPUT_DEBOUNCE_SIG(dbounce_btnC)
    );

    Debounce_Filter #(.DEBOUNCE_LIMIT(10)) btn_inst_L(
    .clk(clk),
    .INPUT_BOUNCE_SIG(btnL),
    .OUTPUT_DEBOUNCE_SIG(dbounce_btnL)
    );

    Debounce_Filter #(.DEBOUNCE_LIMIT(10)) btn_inst_R(
    .clk(clk),
    .INPUT_BOUNCE_SIG(btnR),
    .OUTPUT_DEBOUNCE_SIG(dbounce_btnR)
    );

    Debounce_Filter #(.DEBOUNCE_LIMIT(10)) btn_inst_U(
    .clk(clk),
    .INPUT_BOUNCE_SIG(btnU),
    .OUTPUT_DEBOUNCE_SIG(dbounce_btnU)
    );



    basic_cal_main #(.NUMBERWIDTH(7)) calculater_inst (
    .Clock(clk),
    .i_pushbtn_add(dbounce_btnL),
    .i_pushbtn_substract(dbounce_btnR),
    .i_pushbtn_Multiplication(dbounce_btnU),
    .i_pushbtn_select(dbounce_btnC),
    .sw(SWITCHES),
    .o_result(OUTPUT_RESULT),
    .leds(LEDS)
    );

    Segment_selection sselection_inst(
        .clk(clk),
        .binnumb(OUTPUT_RESULT),
        .seg0(seg0),
        .seg1(seg1),
        .seg2(seg2),
        .seg3(seg3),
        .seg4(seg4),
        .seg5(seg5),
        .seg6(seg6),
        .an0(an0),
        .an1(an1),
        .an2(an2),
        .an3(an3),
        .dp(dp)
    );


   

    
    assign SWITCHES = {sw10,sw9,sw8,sw7,sw3,sw2,sw1,sw0};
    // assign {led10,led9,led8,led7,led3,led2,led1,led0} = OUTPUT_RESULT;
    assign LEDS = {led10,led9,led8,led7,led3,led2,led1,led0};
    
    
endmodule
