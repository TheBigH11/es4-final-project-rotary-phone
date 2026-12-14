//Input: clk, clk pin of encoder, dt pin, and sw pin
//output: 4 bit lvl
//when turned clockwise, it counts up to 9
//when turned counter clockwise, it counts down to 0

module rotary_encoder (
    input logic clk,
    input logic encoder_clk,
    input logic dt,
    input logic sw,
    output logic [3:0] lvl
);

logic [3:0] count = 4'd1;
logic sync_enclk, sync_dt, sync_sw;
logic syncTwo_enclk, syncTwo_dt, syncTwo_sw;

//next state logic
typedef enum logic [1:0] {s0 = 2'b0, s1 = 2'b01, s2 = 2'b10, s3 = 2'b11} statetype;
statetype state = s0, nextstate;


always_comb begin
    nextstate = state;

    case(state)
    s0: begin
        if (!syncTwo_enclk && syncTwo_dt)
            nextstate = s1;
        else if (syncTwo_enclk && !syncTwo_dt)
            nextstate = s3;
    end

    s1: begin
        if (syncTwo_enclk && syncTwo_dt)
            nextstate = s2;
        else if (!syncTwo_enclk && !syncTwo_dt)
            nextstate = s0;
    end

    s2: begin
        if (syncTwo_enclk && !syncTwo_dt)
            nextstate = s3;
        else if (!syncTwo_enclk && syncTwo_dt)
            nextstate = s1;
    end

    s3: begin
        if (!syncTwo_enclk && !syncTwo_dt)
            nextstate = s0;
        else if (syncTwo_enclk && syncTwo_dt)
            nextstate = s2;
    end
    endcase
end

//state register
always_ff @(posedge clk) begin
    state <= nextstate;
    sync_enclk <= encoder_clk;
    sync_dt <= dt;
    sync_sw <= sw;
    syncTwo_enclk <= sync_enclk;
    syncTwo_dt <= sync_dt;
    syncTwo_sw <= sync_sw;
end

//counter
always_ff @(posedge clk) begin
    if (state == s1 && nextstate == s2) begin
        if (count < 4'd9)
            count <= count + 1'b1;
        else 
            count <= 4'd9;
    end else if (state == s3 && nextstate == s2) begin
        if (count > 4'd1)
            count <= count - 1'b1;
        else
            count <= 4'b1;
    end

    if (syncTwo_sw)
        lvl <= count;
end

endmodule
