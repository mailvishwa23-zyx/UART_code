`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 01:05:35 AM
// Design Name: 
// Description: 
// 
// Dependencies: 
// 
// Module Name: transmitter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module uart_tx#(parameter clk_frequency = 10000000,
                    parameter baud_rate = 19200,
                    parameter data_width = 8
                    )(
    input clk,rst_n,tx_en,
    input logic [7:0]data,
    output logic tx,busy

    );

    localparam IDLE = 2'b00;
    localparam START = 2'b01;
    localparam TX = 2'b10;
    localparam STOP = 2'b11;

    localparam clk_width = (clk_frequency + baud_rate/2)/baud_rate;
    localparam WIDTH = $clog2(clk_width);

    reg[WIDTH-1:0] counter = 1'b0;
    reg[$clog2(data_width+3)-1:0] data_counter;
    reg[1:0] state = 2'b00;
    reg[data_width+2:0] payload;



    wire parity = ^data;
    logic start_counter;

    always @(*)begin
        if(state == TX) begin
            tx = payload[0];
        end else begin
            tx = 1'b1;
        end
    end

    always @(posedge clk or negedge rst_n) begin
            if(!rst_n)begin
            counter <= 0;
            state <= IDLE;
            start_counter <=1'b0;      
            data_counter <=1'b0; 
            busy <= 1'b0;
        end else begin
            if(start_counter) begin
            counter <= counter +1;
            end
            case (state)
            IDLE:
            begin
                if(tx_en == 1'b1) state <= START;    
                start_counter <=1'b0;      
                data_counter <=1'b0;      
            end
            START:
            begin
                state <= TX;
                busy <=1'b1;
                payload <= {1'b1,parity,data,1'b0};
                counter <=1'b0;
                start_counter <=1'b1;
            end
            TX:
            begin
                if(data_counter<data_width+3) begin
                    if(counter == clk_width-1) begin
                    counter <=0;
                    payload <= {1'b0,payload[data_width+2:1]};
                    data_counter <= data_counter +1;
                    end
                end else begin
                    data_counter <= 1'b0;
                    state <= STOP;
                end              
            end
            STOP:
            begin
                busy <= 1'b0;
                state <= IDLE;
            end
            endcase

        end

    end




endmodule
