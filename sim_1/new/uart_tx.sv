module transmitter#(parameter clk_frequency = 10000000,
                    parameter baud_rate = 19200,
                    parameter data_width = 8
                    )(
    input clk,rst_n,tx_en,
    input logic data[7:0],
    output logic tx

    );

    localparam IDLE = 2'b00;
    localparam START = 2'b01;
    localparam TX = 2'b10;
    localparam STOP = 2'b11;

    localparam clk_width = clk_frequency/baud_rate + 0.5;
    localparam WIDTH = $clog2(clk_width);

    reg[WIDTH-1:0] counter = 1'b0;
    reg[1:0] state = 2'b00;
    reg[data_width+3:0] payload;





    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)begin
            tx <= 1'b1;
            counter <= 0;
            state <= IDLE;

        end else begin
            case (state)
            IDLE:
            begin
                if(tx_en == 1'b1) state <= START;                
            end
            START:
            begin
                if()
            end
            TX:
            begin
                
            end
            STOP:
            begin
                
            end
            endcase

        end

    end




endmodule