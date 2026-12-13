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
    output logic [5:0] rgb
);

logic [3:0] lvl;
logic [3:0] input_digit;
logic clock_out;
logic new_input;
assign phone_pulse_led = phone_in; // To show rotary pulses

mypll u_pll(clock_in, clock_out, locked);

// Chip oscillator, 48MHz
// SB_HFOSC #(
// .CLKHF_DIV("0b00")
// ) osc (
// .CLKHFPU(1'b1), // Power up
// .CLKHFEN(1'b1), // Enable
// .CLKHF(clk_top) // Clock output
// );


// SUPER HACKY WAY TO TRIGGER RESET for pulse_sensor ONCE AT START
logic pulse_reset = 1;
logic [2:0] reset_counter;

always_ff @(posedge clock_out) begin
    if (reset_counter == 3'b111) begin
        pulse_reset <= 0;
    end
    reset_counter <= reset_counter + 1;
end


pulse_sensor #( .COUNTER_WIDTH(19) ) num_input (
    .in(phone_in),
    .clk(clock_out),
    .out(input_digit),
    .hang_up(hang_up),
    .new_input(new_input),
    .reset(start_level)
);

rotary_encoder encoder (
	.clk(clock_out),
	.encoder_clk(encoder_clk),
	.dt(dt),
	.sw(sw),
	.lvl(lvl)
);

sevseg input_num (
    .in(input_digit),
    .leds(sevseg_leds)
);


// PLL
logic locked;

// VGA
logic [9:0] row;
logic [9:0] col;
vga u_vga(clock_out, hsync, vsync, row, col);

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
    /*  TODO: check magic number with group */
    .level_len(6) // How many bits of level do we have
) u_game_logic (
    .clk(clock_out), // clk
    .start(hang_up), // Tells the game to start
    /*  TODO: figure out which of the inputs goes here */
        // I figured it out. TODO: Test
    .difficulty(lvl), // Current difficulty
    /*  TODO Fix it so that the code doesn't require one num input every clk cycle */
        // Idea, just have a much slower clock that reads the things
        // Henry is making a variable that shows whenever a new number has been input
            // TODO: implement this variable
                // TODO: Test
    .player(input_digit), // Player's most recent input
    .new_input(new_input), // Is the input new
    .start_level(start_level), // Is the level currently starting
    /*  TODO: Update to work with digit (It needs to turn off) */
        // This should now be num's problem. TODO: Check with Henry about that
            /*  Grab reset, which should make .out(num) from pulse_sensor
                a 'd10 (which pattern_gen sees as empty value).
                TODO: test this */
    .current(prompt_digit), // Current accessed thing in RAM
    /*  TODO: this goes into bg_color, but will need to be updated 
        to work with the documentaion in pattern_gen */
        /*  This actually doesn't seem to matter, I think I need a new variable that resets to 2'b0
            but goes to 2'b1 and 2'b10 when the player inputs correctly or incorrectly respectively */
        /* This should now be working. TODO: Check that this is working */
    .correct(bg_color) // Was the last input correct
);

endmodule