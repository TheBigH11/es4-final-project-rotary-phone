module tb_audio_out;

logic clk;
logic sound;

audio_out u_audio_out (
    .clk(clk),
    .enable(1'b1),
    .sound(sound)
);

always begin
    #1;
    clk = ~clk;
end

initial begin
    clk = 1;
    $dumpvars(0, tb_audio_out);
    #10000;
    #10000;
    #10000;
    $finish;
end


endmodule