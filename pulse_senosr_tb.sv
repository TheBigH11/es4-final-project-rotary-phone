// Henry Matchett
// Dec. 2026
// Testbench file for pulse_sensor
// Works best when using a 1bit counter for the pulse_sensor counter_width

module tb_pulse_sensor;
    logic in;
    logic clk;
    logic [3:0] out;
    logic reset;
    logic hang_up;
    logic new_input;

    pulse_sensor #( 
        .COUNTER_WIDTH(1),
        .PREV_WIDTH(10)
    ) u_pulse_sensor (
        .in(in),
        .clk(clk),
        .out(out),
        .new_input(new_input),
        .hang_up(hang_up),
        .reset(reset)
    );

    always begin
        #1;
        clk = ~clk;
    end

    int i;

    initial begin
        $dumpvars(0, tb_pulse_sensor);
        reset = 1;
        in = 1;
        clk = 1;
        #5;
        reset = 0;
        #20;
        for (i = 0; i < 3; i++) begin
            in = 1;
            #5;
            in = 0;
            #5;
            $display("Cycle____");
        end
        in = 1;
        #100;
        $display("ALL DONE!");

        for (i = 0; i < 7; i++) begin
            in = 1;
            #5;
            in = 0;
            #5;
            $display("Cycle____");
        end
        in = 1;
        #200;
        in = 0;
        #200;
        $finish;
    end
endmodule
