module GCD_control (
    input  logic Start_i, CLK, RST,
    input  logic X_neq_Y, X_lt_Y,

    output logic X_sel, Y_sel, X_ld, Y_ld, GCD_ld,
    output logic Done_o
);

typedef enum logic [3:0] {
    S0, S1, S2, S3, S4, S5, S6, S7, S8, S9
} State;

State current_state, next_state;


// 1. State register
always @(posedge CLK or posedge RST) begin
    if (RST)
        current_state <= S0;
    else
        current_state <= next_state;
end


// 2. Next-state logic
always @(*) begin
    case (current_state)
        S0: next_state = S1;

        S1: next_state = (Start_i) ? S2 : S1;

        S2: next_state = S3;

        S3: next_state = S4;

        S4: next_state = (X_neq_Y) ? S5 : S8;

        S5: next_state = (X_lt_Y) ? S6 : S7;

        S6: next_state = S4;

        S7: next_state = S4;

        S8: next_state = S9;

        S9: next_state = (!Start_i) ? S0 : S9;

        default: next_state = S0;
    endcase
end


// 3. Output logic
assign X_sel  = (current_state == S2);
assign Y_sel  = (current_state == S2);

assign X_ld   = (current_state == S2) || (current_state == S7);
assign Y_ld   = (current_state == S2) || (current_state == S6);

assign GCD_ld = (current_state == S9);

assign Done_o = (current_state == S9);

endmodule