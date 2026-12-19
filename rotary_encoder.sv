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

logic [3:0] count = 1;
logic sync_enclk, sync_dt, sync_sw;
logic buff_enclk, buff_dt, buff_sw;
logic [2:0] idx;
logic [3:0] prev_count = 1;
logic [3:0] count_buff;

//next state logic
typedef enum logic [1:0] {s0 = 2'b0, s1 = 2'b01, s2 = 2'b10, s3 = 2'b11} statetype;
statetype state = s0, nextstate;

always_comb begin
    nextstate = state;

    case(state)
    s0: begin
        if (!sync_enclk && sync_dt)
            nextstate = s1;
        else if (sync_enclk && !sync_dt)
            nextstate = s3;
    end

    s1: begin
        if (sync_enclk && sync_dt)
            nextstate = s2;
        else if (!sync_enclk && !sync_dt)
            nextstate = s0;
    end

    s2: begin
        if (sync_enclk && !sync_dt)
            nextstate = s3;
        else if (!sync_enclk && sync_dt)
            nextstate = s1;
    end

    s3: begin
        if (!sync_enclk && !sync_dt)
            nextstate = s0;
        else if (sync_enclk && sync_dt)
            nextstate = s2;
    end
    endcase
end

always_ff @(posedge clk) begin
    state <= nextstate;
    buff_enclk <= encoder_clk;
    buff_dt <= dt;
    buff_sw <= sw;
    sync_enclk <= buff_enclk;
    sync_dt <= buff_dt;
    sync_sw <= buff_sw;

    if (state == s1 && nextstate == s2) begin
        if (count < 9) begin
            if (count_buff == count + 1) begin
                count <= count_buff;
                prev_count <= count;
            end
        end else begin
            count <= 9;
            prev_count <= count;
        end
    end else if (state == s0 && nextstate == s3) begin
        if (count > 1) begin
            count_buff <= prev_count - 1;
            if (count_buff == count - 1) begin
                count <= count_buff;
                prev_count <= count;
            end
        end else begin
            count <= 1;
            prev_count <= count;
        end
    end

    if (sync_enclk==encoder_clk && sync_dt==dt && sync_sw==sw) begin
        idx <= 0;
        if (sync_sw)
        lvl <= count;
    end else if (idx==7) begin
        sync_enclk <= encoder_clk;
        sync_dt <= dt;
        sync_sw <= sw;
    end else begin
        idx <= idx + 1; 
    end 
end

endmodule
