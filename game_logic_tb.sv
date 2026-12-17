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
        clk = 0;
        $display("clk: ", clk);
        start = 0;
        $display("start: ", start);
        difficulty = 4'd5;
        $display("difficulty: ", difficulty);
        player = 4'd10;
        $display("player: ", player);
        new_input = 0;
        $display("new_input: ", new_input);

        $display("\nInitial conditions"); #10;
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        #1;

        start = 1;
        $display("\nStarting"); #10;
        $display("start: ", start);
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        #1;

        player = 4'd1;
        new_input = 1;
        $display("\nNew input");  #10;
        $display("player: ", player);
        $display("new_input: ", new_input);
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        #1;

        $finish;
    end
endmodule