`timescale 1ns / 1ps

module tb;

logic clk1,clk2,rst_n,start,busy;
logic [7:0] ip_data;
logic [8:0]op_data;



top u1(.clk1(clk1),.clk2(clk2),.rst_n(rst_n),.start(start),.busy(busy),.ip_data(ip_data),.op_data(op_data));

initial begin
    clk1 = 0;
    clk2 = 0;
    start = 0;
  end
always #50 clk1 = ~clk1;
always #50 clk2 = ~clk2;


initial begin
    #5;
    rst_n = 0;
    #20
    rst_n = 1;
    #75
    ip_data = 8'b11110101;
    start = 1;
    #2700000
    ip_data = 8'b00001111;
    #2700000
    ip_data = 8'b11001100;
    



end

endmodule