module tb_game_logic;
    logic clk, start; // The clk and start the game
    logic [3:0] difficulty; // Current difficulty
    logic [3:0] player; // Player input
    logic new_input; // Is this input new?
    logic start_level; // Is the level currently starting
    logic [3:0] current; // Current accessed thing in RAM
    logic [1:0] correct; // Was the last input correct

    game_logic #(
        .level_len(5) // How many bits of level do we have
    ) game_logic_tb (
        .clk(clk), // clk
        .start(start), // Tells the game to start
        // TODO: Test
        .difficulty(difficulty), // Current difficulty
        // TODO: Test
        .player(player), // Player's most recent input
        // TODO: Test
        .new_input(new_input), // Is the input new
        // TODO: Test
        .start_level(start_level), // Is the level currently starting
        /*  TODO: test this */
        .current(current), // Current accessed thing in RAM
        /*  TODO: Check that this is working */
        .correct(correct) // Was the last input correct
    );

    always begin
        #1;
        clk = ~clk;
        // $display("clk: ", clk);
    end

    initial begin
        //$dumpvars(0, tb_game_logic);
        difficulty = 4'd1;
        $display("difficulty: ", difficulty);
        clk = 0;
        $display("clk: ", clk);
        
        $display("\nPrestart");
        start = 0; #10;
        $display("start: ", start);
        $display("player: ", player);
        $display("new_input: ", new_input);
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        #1;

        $display("\nStarting");
        start = 1; #10;
        $display("start: ", start);
        $display("player: ", player);
        $display("new_input: ", new_input);
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        #1;

        $display("\nNew input");
        new_input = 1; #10;
        $display("start: ", start);
        $display("player: ", player);
        $display("new_input: ", new_input);
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        #1;

        $finish;
    end
endmodule