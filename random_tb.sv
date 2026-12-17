module tb_random;
    logic clk;
    logic [3:0] difficulty;
    logic [3:0] data;

    random #(
        .size(4)
    ) u_random (
        .clk(clk),
        .difficulty(difficulty), 
        .data(data)
    );

    always begin
        #1;
        clk = ~clk;
    end

    initial begin
        clk = 0;
        difficulty = 1;
        #10;
        $display("data: ", data);

        $finish;
    end
endmodule