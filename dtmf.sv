// Henry Matchett
// Dec. 2026
// Combines two square waves to produce the correct DTMF noise for an input
// number by using freq_mux to look up the corresponding frequency dividers

module dtmf (
    input logic clk,
    input logic enable,
    input logic [3:0] num,
    output logic sound
);

logic sound_high;
logic sound_low;
logic [15:0] freq_div_low;
logic [15:0] freq_div_high;
assign sound = sound_high | sound_low;
// assign sound = sound_high;

square_wave square_wave_high (
    .clk(clk),
    .enable(enable),
    .freq_div(freq_div_high),
    .sound(sound_high)
);

square_wave square_wave_low (
    .clk(clk),
    .enable(enable),
    .freq_div(freq_div_low),
    .sound(sound_low)
);

freq_mux square_wave_freq_mux (
    .number(num),
    .freq_div_1(freq_div_low),
    .freq_div_2(freq_div_high)
);

endmodule