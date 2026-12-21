// Henry Matchett
// Dec. 2026
// Combines two square waves to produce the correct DTMF noise for an input
// number by using freq_mux to look up the corresponding frequency dividers

module dtmf (
    input logic clk,
    input logic [3:0] num,
    input logic trigger,
    output logic sound
);

logic sound_high;
logic sound_low;
logic enable;
logic [12:0] freq_div_low;
logic [12:0] freq_div_high;
logic [22:0] enable_counter;

// Buffer the inputs by one clock cycle
logic trigger_buffer;
logic [3:0] num_buffer;

always_ff @(posedge clk) begin
    if (trigger_buffer) begin
        enable <= 1;
    end
    if (enable) begin
        enable_counter <= enable_counter + 1;
    end
    if (enable_counter == '1) begin
        enable <= 0;
        enable_counter <= 0;
    end
    num_buffer <= num;
    trigger_buffer <= trigger;
end

assign sound = (enable) ? (sound_high | sound_low) : 0;

square_wave square_wave_high (
    .clk(clk),
    .freq_div(freq_div_high),
    .sound(sound_high)
);

square_wave square_wave_low (
    .clk(clk),
    .freq_div(freq_div_low),
    .sound(sound_low)
);

freq_mux square_wave_freq_mux (
    .number(num_buffer),
    .freq_div_1(freq_div_low),
    .freq_div_2(freq_div_high)
);

endmodule