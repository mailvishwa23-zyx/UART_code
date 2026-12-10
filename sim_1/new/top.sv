`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 03:55:31 PM
// Design Name: 
// Module Name: top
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


module top(
    input logic clk1,clk2,rst_n,start,
    
    input logic [7:0] ip_data,
    output logic [7:0] op_data,
    output logic busy

    );

    logic data_line;


    uart_rx u_rx(.clk(clk1),.rst_n(rst_n),.rx_data(data_line),.rx_register(op_data));
    uart_tx u_tx(.clk(clk2),.rst_n(rst_n),.tx_en(start),.data(ip_data),.tx(data_line),.busy(busy));
    
endmodule
