// Henry Matchett
// Dec. 2026
// Generates a square wave using a 48MHz input clock and an input frequency divider

module square_wave (
    input logic clk, // 48MHz clock
    input logic [15:0] freq_div,
    input logic enable, // Not used at the moment
    output logic sound
);

logic [15:0] slow_freq_div = freq_div >> 3;
logic [3:0] duty_cycle; // Duty cycle = 50% -> 25%
logic [15:0] clk_counter;

always_ff @(posedge clk) begin
    if (clk_counter > slow_freq_div) begin
        if (duty_cycle == 0) begin
            sound <= 1;
        end else begin
            sound <= 0;
        end
        clk_counter <= 0;
        duty_cycle <= duty_cycle + 1;
    end else begin
        clk_counter <= clk_counter + 1;
    end
end

endmodule