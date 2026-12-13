module tb_audio_out;

logic clk;
logic sound;

audio_out u_audio_out (
    .clk(clk),
    .sound(sound)
);

always begin
    #1;
    clk = ~clk;
end

initial begin
    clk = 1;
    $dumpvars(0, tb_audio_out);
    #100000;
    $finish;
end


endmodule