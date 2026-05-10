`timescale 1ns / 1ps
module tb_ALB_Kulakovskyi_Romah_IO45;
    reg [3:0] R, S;
    reg CI;
    reg [2:0] H;
    reg [1:0] I;
    wire [3:0] Y, Y_norm;
    wire CO, VO, NO, ZO;


    ALB_Romah_IO45 uut (
        .R(R), .S(S), .CI(CI), .H(H), .I(I),
        .Y(Y), .Y_norm(Y_norm),
        .CO(CO), .VO(VO), .NO(NO), .ZO(ZO)
    );

    initial begin
        $display("=== ALB Simulation Kulakovskyi Denus & Romakh Roman IO-45 ===");
        H = 3'b101;
        CI = 1;

      
        R = 4'b1010; S = 4'b1100; I = 2'b00; #10;
        $display("XOR: R=%b S=%b | Y=%b ZO=%b", R, S, Y, ZO);

        
        R = 4'b0101; S = 4'b0110; I = 2'b01; #10;
        $display("ADD: R=%b S=%b | Y=%b Y_norm=%b CO=%b VO=%b", R, S, Y, Y_norm, CO, VO);

        
        R = 4'b1000; S = 4'b0010; I = 2'b10; #10;
        $display("SUB: R=%b S=%b | Y=%b Y_norm=%b VO=%b", R, S, Y, Y_norm, VO);

        R = 4'b1100; S = 4'b1111; I = 2'b11; #10;
        $display("!R&S: R=%b S=%b | Y=%b NO=%b", R, S, Y, NO);

        $stop;
    end
endmodule
