module tb_game_logic;
    logic clk, hang_up; // The clk and start the game
    logic [3:0] difficulty; // Current difficulty
    logic [3:0] input_digit; // Player input
    logic new_input; // Is this input new?
    logic start_level, next_start_level; // Is the level currently starting
    logic [3:0] current; // Current accessed thing in RAM
    logic [1:0] correct; // Was the last input correct
    
    // Phone shit
    logic phone_in;

    logic [4:0] level;
    logic [4:0] i;
    logic hold_clk_top;

    // TODO This is for the vga
    logic [3:0] digit;
    assign digit = start_level ? current : input_digit;

    pulse_sensor #(
        .COUNTER_WIDTH(1),
        .PREV_WIDTH(10)
    ) num_input (
        .in(phone_in),
        .clk(clk),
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
        .difficulty(difficulty), // Current difficulty
        .player(input_digit), // Player's most recent input
        .new_input(new_input), // Is the input new
        .start_level(start_level), /*.next_start_level(next_start_level),*/ // Is the level currently starting
        .current(current), // Current accessed thing in RAM
        .correct(correct), // Was the last input correct

        .level(level),
        .i(i),
        .hold_clk_top(hold_clk_top)
    );

    always begin
        #1;
        clk = ~clk;
        // $display("clk: ", clk);
    end

    initial begin
        $dumpvars(0, tb_game_logic);
        $display("\nSetup");
        clk = 0;
        $display("clk: ", clk);
        difficulty = 4'd9;
        $display("difficulty: ", difficulty);
        phone_in = 1;
        $display("phone_in: ", phone_in);
        $display("start_level: ", start_level);
        #20;

    // Game 1
        for (int i = 0; i < 10; i++) begin
            phone_in = 1; #5;
            phone_in = 0; #5;
        end
        phone_in = 1; #100;

    // Game 2
    // Round 1
        for (int i = 0; i < 5; i++) begin
            phone_in = 1; #5;
            phone_in = 0; #5;
        end
        phone_in = 1; #100;

    // Round 2
        for (int i = 0; i < 5; i++) begin
            phone_in = 1; #5;
            phone_in = 0; #5;
        end
        phone_in = 1; #100;

        for (int i = 0; i < 2; i++) begin
            phone_in = 1; #5;
            phone_in = 0; #5;
        end
        phone_in = 1; #100;

        // fail intentionally
        for (int i = 0; i < 1; i++) begin
            phone_in = 1; #5;
            phone_in = 0; #5;
        end
        phone_in = 1; #100;

    // Game 3
        for (int i = 0; i < 5; i++) begin
            phone_in = 1; #5;
            phone_in = 0; #5;
        end
        phone_in = 1; #100;

    // End of the stuff
        phone_in = 0; #200;
        
        $finish;
    end
endmodule