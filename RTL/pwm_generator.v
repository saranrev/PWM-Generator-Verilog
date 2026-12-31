`timescale 1ns / 1ps

module pwm_generator (
    input  wire clk,
    input  wire rst,
    output wire pwm_out
);
    localparam [7:0] DUTY = 8'd69;

    reg [7:0] counter = 8'd0;

    always @(posedge clk) begin
        if (rst)
            counter <= 8'd0;
        else
            counter <= counter + 8'd1;
    end

    assign pwm_out = (counter < DUTY);
endmodule
