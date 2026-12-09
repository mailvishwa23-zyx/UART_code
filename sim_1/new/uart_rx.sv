`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 21:11:20
// Design Name: 
// Module Name: uart_rx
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


module uart_rx #(parameter int_clck_frq = 10MHz,
                 parameter baud_rate =  19200,
                 parameter oversampler_val = 8)(
    input clk, rst_n,
    input logic rx_data[7:0]; 

    );

    localparam IDLE = 2'b00;
    localparam START = 2'b01;
    localparam RECEIVE = 2'b10;
    localparam STOP = 2'b11;      

    localparam clk_width = (int_clck_frq/(baud_rate * oversampler_val)) + 0.5;
    localparam WIDTH = $clog2(clk_width);
    
    reg[WIDTH-1, 0] count = 1'b0;
    reg[1:0] state = 1'b0;

    wire tick;


    always@(posedge clk or negedge rst_n) begin
        
    end


endmodule
