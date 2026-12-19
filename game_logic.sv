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
module game_logic #(parameter level_len=6) (
    input logic clk, start, // The clk and start the game
    input logic [3:0] difficulty, // Current difficulty
    input logic [3:0] player, // Player input
    input logic new_input, // Is this input new?
    output logic start_level = '0, // Is the level currently starting
    output logic [3:0] current, // Current accessed thing in RAM
    output logic [1:0] correct = 2'b0, // Was the last input correct

    // TEST CODE
    output logic [level_len-1:0] level = '0,
    output logic [level_len-1:0] i = '0
);
    // I should pipe down level to the seqence storage
    logic [level_len-1:0] cur_addr;
    // logic [level_len-1:0] level = '0;
    // logic [level_len-1:0] i = '0;
    logic playing = 0;

    // TODO This should be [23:0], I'm changing it for testing
    logic [1:0] hold_clk = 0;
    logic first = 1;

    /*  TODO: Look into this
        Idea: What if we have a always_ff statement that updates each of the variabels
        that are supposed to update with hold_clk */
    always_ff @(posedge hold_clk[23]) begin
        correct <= next_correct;
        i <= next_i;
        cur_addr <= next_cur_addr;
        start_level <= next_start_level;
        level <= next_level;
        playing <= next_playing;
        first <= next_first;
    end

    // I think I need a drastically slower clock speed for this
    always_ff @(posedge clk) begin
        //$display("I know this will be ugly but I have to check: ", playing);
        if (playing) begin
            /*  This should loop through the sequence when then level starts,
                and then turn itself off when the sequence is done */
            //$display("start_level: ", start_level, ", i: ", i, ", level: ", level);
            if (start_level && i <= level) begin
                //$display("hold_clk: ", hold_clk);
                if (~first) begin
                    //$display("correct Prompt: ", correct, " -> 3");
                    next_correct <= 2'b11; // This is the prompt color
                    next_i <= i + 1;
                    next_cur_addr <= i;
                end
                else next_first <= 0;
            end
            /*  Ends the loop if it's gone through everything 
                (Puts start_level down and resets curr_addr) */
            else if (start_level) begin
                if (hold_clk == 0) begin
                    start_level <= 1'b0;
                    cur_addr <= 'b0;
                end
            end
            
            // User input section
            else begin
                // Make sure we're not working with a stale input
                if (new_input) begin
                    // If the player input matches the current digit
                    //$display("player: ", player, ", current: ", current);
                    if (player == current) begin
                        // If the end of the level is reached, move to the next level
                        correct <= 2'b01;
                        //$display("correct Correct: ", correct, " -> 1");
                        //$display("correct is 1 after this: ", correct, "\n");
                        if (cur_addr == level) begin
                            // I want to set the w_once to be on (maybe it should just be start_level)
                            start_level <= 1'b1;
                            i <= 'b0;
                            level <= level + 1; // This will break if we get past max level?
                        end
                        // Move to the next address if that wasn't the end of the level
                        else cur_addr <= cur_addr + 1;
                    end
                    else begin
                        // Output loss
                        correct <= 2'b10;
                        //$display("correct Incorrect: ", correct, " -> 2");
                        //$display("correct is 2 after this: ", correct, "\n");
                        playing <= 1'b0;
                    end
                    hold_clk <= 0;
                end
                if (hold_clk == 0) begin
                    if (~first) begin
                        correct <= 2'b00;
                        //$display("correct Default: ", correct, " -> 0");
                    end
                    else first <= 0;
                end
            end
            hold_clk <= hold_clk + 1;
        end
        else begin
            // This block will execute each tick if the game is lost
            if (start) begin
                //$display("\nRESET (not playing, start)\n");
                playing <= 1'b1;
                level <= 'b0;
                hold_clk <= 0;
                start_level <= 1;
                i <= 'b0;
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