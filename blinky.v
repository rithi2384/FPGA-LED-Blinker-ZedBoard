`timescale 1ns / 1ps
`default_nettype none

module blinky(
    input wire clk,
    input wire reset,
    input wire direction,
    output reg [7:0] leds
);

    reg [25:0] count;

    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
            leds <= 8'b00000001;
        end
        else if (count == 26'd49999999) begin
            count <= 0;

            if (direction)
                leds <= {leds[6:0], leds[7]};
            else
                leds <= {leds[0], leds[7:1]};
        end
        else begin
            count <= count + 1;
        end
    end

endmodule

`default_nettype
