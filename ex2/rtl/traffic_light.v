`timescale 1ns/1ps

module traffic_light (
    input  wire             clk,
    input  wire             rst_n,
    input  wire             en,
    output wire [2-1:0]     color
);
localparam RED    = 0;
localparam GREEN  = 1;
localparam YELLOW = 2;
reg [2-1:0] state,n_state;
reg [5-1:0] red_cnt,green_cnt,yellow_cnt;

always @(posedge clk) begin
    if(!rst_n)begin
        state <= RED;
    end else begin
        state <= n_state;
    end
end

always @(*) begin
    case(state)
        RED    : n_state = en & (red_cnt == 5'd8) ? GREEN : RED;
        GREEN  : n_state = green_cnt  == 5'd19 ? YELLOW : GREEN;
        YELLOW : n_state = yellow_cnt == 5'd2 ? RED : YELLOW;
        default: n_state = RED;
    endcase
end

always @(posedge clk) begin
    if(!rst_n)begin
        red_cnt    <= 'b0;
        green_cnt  <= 'b0;
        yellow_cnt <= 'b0;
    end
    else begin
        red_cnt    <= state==RED&en ? red_cnt   +1 : 0;
        green_cnt  <= state==GREEN  ? green_cnt +1 : 0;
        yellow_cnt <= state==YELLOW ? yellow_cnt+1 : 0;
    end
end

assign color = state;
endmodule
