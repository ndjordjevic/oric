// Chapter 1, Go further 1: blink the LED three times a second.
//
// The math:
//   3 blinks a second, and one blink is 2 flips (on, then off)
//   -> 6 flips a second.
//   The clock ticks 27,000,000 times a second.
//   -> one flip every 27,000,000 / 6 = 4,500,000 ticks.
module top (
    input  wire clk,   // the board's 27 MHz clock
    output wire led
);
    parameter FLIP_TICKS = 27_000_000 / 6;   // 4,500,000

    // 4,500,000 fits in 23 bits (max 8,388,607).
    reg [22:0] ticks = 0;
    reg        on    = 0;

    always @(posedge clk) begin
        if (ticks == FLIP_TICKS - 1) begin
            ticks <= 0;
            on    <= ~on;
        end else begin
            ticks <= ticks + 1;
        end
    end

    // The LED lights up when its pin is LOW.
    assign led = ~on;
endmodule
