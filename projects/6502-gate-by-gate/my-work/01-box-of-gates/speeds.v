// Chapter 1, Go further 3: a button switches between two speeds.
//   Button up:   1 blink a second   (flip every 27,000,000 ticks)
//   Button held: 3 blinks a second  (flip every  4,500,000 ticks)
module top (
    input  wire clk,   // the board's 27 MHz clock
    input  wire btn1,  // the third pin: 1 while the button is held
    output wire led
);
    parameter SLOW = 27_000_000;       // 1 blink a second
    parameter FAST = 27_000_000 / 6;   // 3 blinks a second

    // Choose between the two numbers, like C: cond ? a : b
    wire [24:0] limit = btn1 ? FAST : SLOW;

    reg [24:0] ticks = 0;   // 25 bits: big enough for SLOW
    reg        on    = 0;

    always @(posedge clk) begin
        // ">=" and not "==": if you press the button when ticks is
        // already past FAST, "==" would miss it, and the counter would
        // run on to 33,554,431 and wrap (about 1.2 s with no flip).
        if (ticks >= limit - 1) begin
            ticks <= 0;
            on    <= ~on;
        end else begin
            ticks <= ticks + 1;
        end
    end

    // The LED lights up when its pin is LOW.
    assign led = ~on;
endmodule
