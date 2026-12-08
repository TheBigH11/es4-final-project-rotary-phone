module pulse_sensor (
    input logic in,
    input logic clk,
    output logic out
);

logic previous;

always_ff @(posedge clk) begin
    if (~previous & in) begin
        out <= 1;
    end else begin
        out <= 0;
    end
    previous <= in;
end

endmodule
