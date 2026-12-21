module top (
	// phone
    input logic phone_in,
    output logic phone_pulse_led,
    output logic hang_up,
    output logic [6:0] sevseg_leds,

	// push button
	input logic push_one,
	input logic push_two,
    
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
.CLKHF(clk_top), // Clock output

// Undefined signals
.TRIM0(),
.TRIM1(),
.TRIM2(),
.TRIM3(),
.TRIM4(),
.TRIM5(),
.TRIM6(),
.TRIM7(),
.TRIM8(),
.TRIM9()
);


// PLL
logic locked;

// Prompt gen
logic [1:0] bg_color;
logic start_level;
logic [3:0] prompt_digit;

logic [3:0] digit;

mypll u_pll(clock_in, clock_out, locked);

pulse_sensor #( .COUNTER_WIDTH(18) ) num_input (
    .in(phone_in),
    .clk(clock_out),
    .out(input_digit),
    .hang_up(hang_up),
    .new_input(new_input),
    .reset(start_level)
);

logic [3:0] diff_count;
push_button button (
	.hang_up(hang_up),
    .clk(clock_out),
	.push_one(push_one),
	.push_two(push_two),
    .count(diff_count),
	.lvl(diff)
);

sevseg input_num (
    .in(diff_count),
    .leds(sevseg_leds)
);

dtmf sound_out (
    .clk(clk_top),
    .sound(sound),
    .num(input_digit),
    .trigger(new_input)
);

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

pattern_gen u_pattern_gen(
    .row(row),
    .col(col),
    .digit(digit),
    .bg_color(bg_color),
    .rgb(rgb)
);

game_logic #(
    .level_len(5) // How many bits of level do we have
) u_game_logic (
    .clk(clock_out), // clk
    .start(~hang_up), // Tells the game to start
    .difficulty(diff), // Current difficulty
    .player(input_digit), // Player's most recent input
    .new_input(new_input), // Is the input new
    .start_level(start_level), // Is the level currently starting
    .current(prompt_digit), // Current accessed thing in RAM
    .correct(bg_color), // Was the last input correct
    .digit(digit)
);

endmodule
