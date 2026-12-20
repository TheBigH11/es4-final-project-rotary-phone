/*  This should get the inputs from the other components
            clk (top module)
            difficulty (rotery dial)
            player inputs (rotery phone)
        output to the other components
            playing the sequece of tones (reading throught the RAM after each level)
                also should have the corosponding numbers to output to the VGA?
            Whether the game is still being played (1 for game on, 0 for loss)
        and then do the internal tracking of 
            the current sequence
            the player's position in that sequence
            however I plan to get around perameters
    */
module game_logic #(parameter level_len=6, hold_clk_len = 23) (
    input logic clk, start, // The clk and start the game
    input logic [3:0] difficulty, // Current difficulty
    input logic [3:0] player, // Player input
    input logic new_input, // Is this input new?
    output logic start_level = '0, // Is the level currently starting
    output logic [3:0] current, // Current accessed thing in RAM
    output logic [1:0] correct = 2'b0, // Was the last input correct

    output logic [3:0] digit = 'hA // This is for the vga, but on my time

    // TEST CODE
    // output logic [level_len-1:0] level = '0,
    // output logic [level_len-1:0] i = '0,
    //output logic hold_clk_top 
);
    // I should pipe down level to the seqence storage
    logic [level_len-1:0] cur_addr = 0, next_cur_addr = 0;
    
    logic [level_len-1:0] level = '0;
    logic [level_len-1:0] next_level = '0;
    
    logic [level_len-1:0] i = '0;
    logic [level_len-1:0] next_i = '0;
    
    logic playing = 0, next_playing = 0;

    logic [1:0] next_correct = 2'b00;
    logic default_in_a_sec = 0;
    logic next_start_level = 0;

    logic first = 1;

    logic [3:0] next_digit;

    /*  TODO: Look into this
        Idea: What if we have a always_ff statement that updates each of the variabels
        that are supposed to update with hold_clk */
    // TODO this should be hold_clk[hold_clk_len]
    logic [hold_clk_len:0] hold_clk = 0;
    //assign hold_clk_top = hold_clk[2];
    always_ff @(posedge hold_clk[hold_clk_len]) begin
        if ((digit !== next_digit) | (level == 'b1)) begin 
            if ((next_correct == 2'b00) & (~default_in_a_sec)) default_in_a_sec = 1;
            else if (default_in_a_sec) begin
                correct <= next_correct;
                default_in_a_sec = 0;
            end
            else correct <= next_correct;
        end
        digit <= next_digit;        
        i <= next_i;
        cur_addr <= next_cur_addr;
        start_level <= next_start_level;
        level <= next_level;
        //playing <= next_playing;
    end

    // I think I need a drastically slower clock speed for this
    always_ff @(posedge clk) begin
        next_digit <= start_level ? current : player;
        if (playing) begin
            /*  This should loop through the sequence when then level starts,
                and then turn itself off when the sequence is done */
            if (start_level && i <= level) begin
                if (~first) begin
                    next_correct <= 2'b11; // This is the prompt color
                    next_i <= i + 1;
                    next_cur_addr <= i;
                end
                else first <= 0;
            end
            /*  Ends the loop if it's gone through everything 
                (Puts start_level down and resets curr_addr) */
            else if (start_level) begin
                next_start_level <= 1'b0;
                next_cur_addr <= 'b0;
                next_correct <= 2'b00;
            end
            
            // User input section
            else begin
                // Make sure we're not working with a stale input
                if (new_input) begin
                    // If the player input matches the current digit
                    if (player == current) begin
                        // If the end of the level is reached, move to the next level
                        next_correct <= 2'b01;
                        if (cur_addr == level) begin
                            // I want to set the w_once to be on (maybe it should just be start_level)
                            next_start_level <= 1'b1;
                            next_i <= 'b0;
                            next_level <= level + 1; // This will break if we get past max level?
                        end
                        // Move to the next address if that wasn't the end of the level
                        else next_cur_addr <= cur_addr + 1;
                    end
                    else begin
                        // Output loss
                        next_correct <= 2'b10;
                        playing <= 1'b0;
                    end
                    hold_clk <= 0;
                end
                // else if next_correct <= 2'b00;
            end
            hold_clk <= hold_clk + 1;
        end
        else begin
            // This block will execute each tick if the game is lost
            if (start) begin
                playing <= 1'b1;
                next_playing <= 1'b1;
                
                // level <= 'b0;
                next_level <= 'b0;
                
                hold_clk <= 0;
                
                // start_level <= 1;
                next_start_level <=1;
                
                // i <= 'b0;
                next_i <= 'b0;
                next_cur_addr <= 0;

                first <= 1;
            end
        end
    end
    
    // I love magic numbers!
    sequence_storage #(
        .data_len(4), .addr_len(level_len)
    ) u_sequence_storage (
        .clk(clk), 
        .w_once(start_level), 
        .cur_addr(cur_addr), 
        .difficulty(difficulty),
        .reset(~playing), // This should work, we want to reset on loss
        .current(current)
    );
endmodule