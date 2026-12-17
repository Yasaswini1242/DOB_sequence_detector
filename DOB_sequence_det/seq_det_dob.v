
module seq_det_10001110 (
    input  wire clk,
    input  wire rst,
    input  wire din,
    output reg  o_det
);

    localparam [2:0]
        S0 = 3'd0,
        S1 = 3'd1,
        S2 = 3'd2,
        S3 = 3'd3,
        S4 = 3'd4,
        S5 = 3'd5,
        S6 = 3'd6,
        S7 = 3'd7;

    reg [2:0] state, next_state;

    always @(*) begin
        case (state)
            S0: next_state = din ? S1 : S0;
            S1: next_state = din ? S1 : S2;
            S2: next_state = din ? S1 : S3;
            S3: next_state = din ? S1 : S4;
            S4: next_state = din ? S5 : S0;
            S5: next_state = din ? S6 : S2;
            S6: next_state = din ? S7 : S2;
            S7: next_state = din ? S1 : S2;
            default: next_state = S0;
        endcase
    end

    always @(posedge clk) begin
        if (rst) begin
            state <= S0;
            o_det <= 1'b0;
        end else begin
            state <= next_state;

            if ((state == S7) && (din == 1'b0))
                o_det <= 1'b1;
            else
                o_det <= 1'b0;
        end
    end

endmodule