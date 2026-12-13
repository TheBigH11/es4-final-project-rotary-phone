module top (
	//phone
    input logic phone_in,
    output logic phone_pulse_led,
    output logic hang_up,
    output logic [6:0] sevseg_leds,

	//rotary encoder
	input logic encoder_clk,
	input logic dt,
	input logic sw,
    
    // VGA
    input logic clock_in,
    output logic hsync, vsync,
    output logic [5:0] rgb,

    // Sound output
    output logic sound,

    output logic clk_output
);

logic [3:0] lvl;
logic [3:0] num;
logic clock_out;
logic clk_top;
assign phone_pulse_led = phone_in; // To show rotary pulses

assign clk_output = clk_top;

mypll u_pll(clock_in, clock_out, locked);

// Chip oscillator, 48MHz
SB_HFOSC #(
.CLKHF_DIV("0b00")
) osc (
.CLKHFPU(1'b1), // Power up
.CLKHFEN(1'b1), // Enable
.CLKHF(clk_top) // Clock output
);


// SUPER HACKY WAY TO TRIGGER RESET for pulse_sensor ONCE AT START
logic pulse_reset = 1;
logic [2:0] reset_counter;

always_ff @(posedge clock_out) begin
    if (reset_counter == 3'b111) begin
        pulse_reset <= 0;
    end
    reset_counter <= reset_counter + 1;
end


pulse_sensor #( .COUNTER_WIDTH(20) ) num_input (
    .in(phone_in), // Phone input pulses
    .clk(clock_out), // 12MHz clock
    .out(num), // One decimal digit output
    .hang_up(hang_up), // On or off based on reciever
    .reset(pulse_reset) // Set initial values
);

rotary_encoder encoder (
	.clk(clock_out),
	.encoder_clk(encoder_clk),
	.dt(dt),
	.sw(sw),
	.lvl(lvl)
);

sevseg input_num (
    .in(num), // One decimal digit
    .leds(sevseg_leds) // Outputs to sevseg leds
);

audio_out sound_out (
    .clk(clk_top), //
    .enable(1'b1),
    .sound(sound)
);


// PLL
logic locked;

// VGA
logic [9:0] row;
logic [9:0] col;
vga u_vga(clock_out, hsync, vsync, row, col);

logic [3:0] digit = 7;
logic [1:0] bg_color = 2'b00;

pattern_gen u_pattern_gen(row, col, digit, bg_color, rgb);

endmodule
