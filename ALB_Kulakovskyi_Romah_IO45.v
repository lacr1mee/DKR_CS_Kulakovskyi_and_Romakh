module ALB_Kulakovskyi_Romah_IO45 (
    input [3:0] R,
    input [3:0] S,
    input CI,
    input [2:0] H,
    input [1:0] I,
    output reg [3:0] Y,
    output reg [3:0] Y_norm,
    output reg CO,
    output reg VO,
    output reg NO,
    output reg ZO
);
    wire [3:0] res_xor  = R ^ S;
    wire [4:0] res_add  = R + S + CI;
    wire [4:0] res_sub  = R - S - 1 + CI;
    wire [3:0] res_nand = (~R) & S;

    always @(*) begin
        if (H == 3'b101) begin
            case (I)
                2'b00: begin
                    Y = res_xor;
                    CO = 0;
                    VO = 0;
                end
                2'b01: begin
                    Y = res_add[3:0];
                    CO = res_add[4];
                    VO = (R[3] == S[3]) && (Y[3] != R[3]);
                end
                2'b10: begin
                    Y = res_sub[3:0];
                    CO = res_sub[4];
                    VO = (R[3] != S[3]) && (Y[3] != R[3]);
                end
                2'b11: begin
                    Y = res_nand;
                    CO = 0;
                    VO = 0;
                end
                default: begin
                    Y = 4'b0000;
                    CO = 0;
                    VO = 0;
                end
            endcase
        end else begin
            Y = 4'b0000;
            CO = 0;
            VO = 0;
        end

        NO = Y[3];
        ZO = (Y == 4'b0000);

        if (Y[3] != Y[2])
            Y_norm = {1'b0, Y[3:1]};
        else
            Y_norm = Y;
    end
endmodule