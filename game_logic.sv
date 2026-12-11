/*  This should get the inputs from the other components
            clk (top module)
            difficulty (rotery dial) TODO
            player inputs (rotery phone)
        output to the other components
            playing the sequece of tones (reading throught the RAM after each level)
                also should have the corosponding numbers to output to the VGA?
        and then do the internal tracking of 
            the current sequence
            the player's position in that sequence
            ciel(log2(max))?
            however I plan to get around perameters
    */
module game_logic #(perameter level_len) (
    input logic clk,
    input logic [3:0] difficulty,
    input logic [3:0] player,
    output logic [3:0] current
);
    logic start_level;
    // I should pipe down level to the seqence storage
    logic [level_len-1:0] i, level, cur_addr;
    
    always_ff @(posedge clk) begin
        /*  This should loop through the sequence when then level starts,
            and then turn itself off when the sequence is done */
        if (start_level && i < level) begin
            i <= i + 1;
            cur_addr <= i;
        end
        /*  Ends the loop if it's gone through everything 
            (Puts start_level down and resets curr_addr) */
        else if (start_level) begin
            start_level = 1'b0;
            curr_addr = 'b0;
        end
        
        // User input section
        else begin
            // If the player input matches the current digit
            if (player == current)
                // If the end of the level is reached, move to the next level
                if (cur_addr == level) begin
                    // I want to set the w_once to be on (maybe it should just be start_level)
                    start_level <= 1'b1;
                    i <= 'b0;
                end
                // Move to the next address if that wasn't the end of the level
                else cur_addr <= cur_addr + 1;
            else begin
                // TODO
                // Reset the whole thing
                    // Idea, instead of reseting the RAM, we just write over it like a good memory
                level = 'b0;
                // Output loss
            end
        end
    end
    
    // I love magic numbers!
    sequence_storage #(.data_len(4), .addr_len(level_len)) 
        u_sequence_storage (.clk(clk), .w_once(start_level), .cur_addr(cur_addr), .current(current));
endmodule