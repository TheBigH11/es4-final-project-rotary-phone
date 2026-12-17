module top (
	// phone
    input logic phone_in,
    output logic phone_pulse_led,
    output logic hang_up,
    output logic [6:0] sevseg_leds,

	// rotary encoder
	input logic encoder_clk,
	input logic dt,
	input logic sw,
    
    // VGA
    input logic clock_in,
    output logic hsync, vsync,
    output logic [5:0] rgb,

    // sound
    output logic sound
);

logic [3:0] diff;
logic [3:0] input_digit;
logic clock_out; // 25.125MHz
logic clk_top; // 48MHz
logic new_input;
assign phone_pulse_led = phone_in; // To show rotary pulses

SB_HFOSC #(
.CLKHF_DIV("0b00")
) osc (
.CLKHFPU(1'b1), // Power up
.CLKHFEN(1'b1), // Enable
.CLKHF(clk_top) // Clock output
);

mypll u_pll(clock_in, clock_out, locked);

pulse_sensor #( .COUNTER_WIDTH(19) ) num_input (
    .in(phone_in),
    .clk(clock_out),
    .out(input_digit),
    .hang_up(hang_up),
    .new_input(new_input),
    .reset(start_level)
);

// rotary_encoder encoder (
// 	.clk(clock_out),
// 	.encoder_clk(encoder_clk),
// 	.dt(dt),
// 	.sw(sw),
// 	.lvl(diff)
// );

assign diff = 4'd5; // Temporary for testing

sevseg input_num (
    .in(input_digit),
    .leds(sevseg_leds)
);

// square_wave sound_out (
//     .clk(clk_top), //
//     .enable(1'b1),
//     .sound(sound),
//     .freq_div(16'hFFFF)
// );

dtmf sound_out (
    .clk(clk_top),
    .enable(~hang_up),
    .sound(sound),
    .num(input_digit)
);

// PLL
logic locked;

// VGA
logic [9:0] row;
logic [9:0] col;
vga u_vga(
    .clk(clock_out), 
    .hsync(hsync), 
    .vsync(vsync),
    .row(row), 
    .col(col)
);

logic [1:0] bg_color;
logic start_level;
logic [3:0] prompt_digit;

pattern_gen u_pattern_gen(
    .row(row),
    .col(col),
    .digit(start_level ? prompt_digit : input_digit),
    .bg_color(bg_color),
    .rgb(rgb)
);

game_logic #(
    .level_len(5) // How many bits of level do we have
) u_game_logic (
    .clk(clock_out), // clk
    .start(hang_up), // Tells the game to start
    // TODO: Test
    .difficulty(diff), // Current difficulty
    // TODO: Test
  .player(input_digit), // Player's most recent input
    .new_input(new_input), // Is the input new
    .start_level(start_level), // Is the level currently starting
    /*  TODO: test this */
  .current(prompt_digit), // Current accessed thing in RAM
    /*  TODO: Check that this is working */
    .correct(bg_color) // Was the last input correct
);

endmodule