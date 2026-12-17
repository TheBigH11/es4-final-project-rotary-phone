module tb_game_logic;
    logic clk, hang_up; // The clk and start the game
    logic [3:0] difficulty; // Current difficulty
    logic [3:0] input_digit; // Player input
    logic new_input; // Is this input new?
    logic start_level; // Is the level currently starting
    logic [3:0] current; // Current accessed thing in RAM
    logic [1:0] correct; // Was the last input correct
    
    // Phone shit
    logic phone_in;

    logic [4:0] level;
    logic [4:0] i;

    pulse_sensor #( .COUNTER_WIDTH(19) ) num_input (
    .in(phone_in),
    .clk(clock_out),
    .out(input_digit),
    .hang_up(hang_up),
    .new_input(new_input),
    .reset(start_level)
);

    game_logic #(
        .level_len(5) // How many bits of level do we have
    ) game_logic_tb (
        .clk(clk), // clk
        .start(~hang_up), // Tells the game to start
        // TODO: Test
        .difficulty(difficulty), // Current difficulty
        // TODO: Test
        .player(input_digit), // Player's most recent input
        // TODO: Test
        .new_input(new_input), // Is the input new
        // TODO: Test
        .start_level(start_level), // Is the level currently starting
        /*  TODO: test this */
        .current(current), // Current accessed thing in RAM
        /*  TODO: Check that this is working */
        .correct(correct), // Was the last input correct

        .level(level),
        .i(i)
    );

    always begin
        #1;
        clk = ~clk;
        // $display("clk: ", clk);
    end

    initial begin
        //$dumpvars(0, tb_game_logic);
        $display("\nSetup");
        clk = 0;
        $display("clk: ", clk);
        hang_up = 1;
        $display("hang_up: ", hang_up);
        difficulty = 4'd5;
        $display("difficulty: ", difficulty);
        phone_in = 1;
        #2;

        $display("\nInitial conditions"); #10;
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        $display("level: ", level);
        $display("i: ", i);
        #2;

        start = 1;
        $display("\nStarting"); #10;
        $display("start: ", start);
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        $display("level: ", level);
        $display("i: ", i);
        #2;

        $display("\nFirst level");  #20;
        $display("player: ", player);
        $display("new_input: ", new_input);
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        $display("level: ", level);
        $display("i: ", i);
        #2;
        new_input = 0;

        player = 4'd10;
        new_input = 1; #2;
        $display("\nSecond level");  #10;
        $display("player: ", player);
        $display("new_input: ", new_input);
        $display("start_level: ", start_level); 
        $display("current: ", current);
        $display("correct: ", correct);
        $display("level: ", level);
        $display("i: ", i);
        #2;
        new_input = 0;

        $finish;
    end
endmodule