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


module uart_rx #(parameter int_clck_frq = 10000000,
                 parameter baud_rate =  19200,
                 parameter oversampler_val = 8)(
    input clk, rst_n,
    input logic rx_data,
    output reg[8:0] rx_register
);

    localparam IDLE = 2'b00;
    localparam START = 2'b01;
    localparam RECEIVE = 2'b10;
    localparam STOP = 2'b11;      

    localparam integer clk_countMax = (int_clck_frq/(baud_rate)) + 0.5;
    localparam integer WIDTH = $clog2(clk_countMax);
    
    reg[WIDTH-1: 0] counter = 0;
    reg[1:0] state = 1'b0;

    logic tick;
    reg[3:0] data_counter = 0;
    reg[8:0] rx_buffer = 0;
    // baud rate configuration for Tick signal to sample the received signal 
    always@(posedge clk or negedge rst_n) begin
        if((!rst_n) || (counter == clk_countMax)) begin
           counter <= 1'b0;
           tick <= 1'b0;
        end else if(counter == clk_countMax /2) begin
            counter <= counter + 1'b1;
            tick    <= 1'b1;
        end else begin
            counter <= counter + 1'b1;
            tick <= 1'b0;
        end
    end

    
    always @(posedge clk or negedge rst_n) begin


        if(!rst_n) begin
            counter <= 1'b0;
            tick <= 1'b0;
            state <= IDLE;
        end else begin
            case (state)
                IDLE: begin
                    if(rx_data == 1) state <= IDLE;
                    else state <= START;
                end
                START: begin
                    if(tick) state <= RECEIVE;
                    else state <= START;
                end
                RECEIVE: begin
                    if(tick) begin
                        rx_buffer[data_counter] <= rx_data;
                        data_counter <= data_counter + 1;
                        if(data_counter == 9) begin
                            state <= STOP;
                            data_counter <= 0;
                        end
                    end
                end
                STOP: begin
                    counter <= 1'b0;
                    tick <= 1'b0;
                    state <= IDLE;
                    rx_register <= rx_buffer;
                    rx_buffer <= 8'b0;
                end
                default: state <= IDLE;
            endcase
        end
    end



endmodule
