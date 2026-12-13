`timescale 1ns / 1ps

module part_c_tb();
    reg sw0, sw1, sw2, sw3;
    reg sw4, sw5, sw6, sw7;
    reg cin;
    wire d1_0, d1_1, d1_2, d1_3, d1_4, d1_5, d1_6;
    wire d0_0, d0_1, d0_2, d0_3, d0_4, d0_5, d0_6;
    wire seg_d1, seg_d0;

    integer a, b, c;
    integer total, exp_tens, exp_ones, errors;
    reg [6:0] obs_d1, obs_d0;

    function [6:0] seg7;
        input integer digit;
        begin
            case (digit)
                // Active-high {g, f, e, d, c, b, a}
                0: seg7 = 7'b0111111;
                1: seg7 = 7'b0000110;
                2: seg7 = 7'b1011011;
                3: seg7 = 7'b1001111;
                4: seg7 = 7'b1100110;
                5: seg7 = 7'b1101101;
                6: seg7 = 7'b1111101;
                7: seg7 = 7'b0000111;
                8: seg7 = 7'b1111111;
                9: seg7 = 7'b1101111;
                default: seg7 = 7'b0000000;
            endcase
        end
    endfunction

    part_c_wrapper UUT (
        .sw0(sw0), .sw1(sw1), .sw2(sw2), .sw3(sw3),
        .sw4(sw4), .sw5(sw5), .sw6(sw6), .sw7(sw7),
        .cin(cin),
        .d1_0(d1_0), .d1_1(d1_1), .d1_2(d1_2), .d1_3(d1_3), .d1_4(d1_4), .d1_5(d1_5), .d1_6(d1_6),
        .d0_0(d0_0), .d0_1(d0_1), .d0_2(d0_2), .d0_3(d0_3), .d0_4(d0_4), .d0_5(d0_5), .d0_6(d0_6),
        .seg_d1(seg_d1), .seg_d0(seg_d0)
    );

    initial begin
        errors = 0;
        for (a = 0; a < 16; a = a + 1) begin
            for (b = 0; b < 16; b = b + 1) begin
                for (c = 0; c < 2; c = c + 1) begin
                    {sw3, sw2, sw1, sw0} = a[3:0];
                    {sw7, sw6, sw5, sw4} = b[3:0];
                    cin = c[0];
                    #100;
                    total = a + b + c;
                    exp_tens = total / 10;
                    exp_ones = total % 10;
                    obs_d1 = {d1_6, d1_5, d1_4, d1_3, d1_2, d1_1, d1_0};
                    obs_d0 = {d0_6, d0_5, d0_4, d0_3, d0_2, d0_1, d0_0};
                    if (seg_d1 !== 1'b1 || seg_d0 !== 1'b1 ||
                        obs_d1 !== seg7(exp_tens) || obs_d0 !== seg7(exp_ones)) begin
                        $display("FAIL a=%0d b=%0d cin=%0d sum=%0d exp=%0d%0d d1=%b d0=%b",
                                 a, b, c, total, exp_tens, exp_ones, obs_d1, obs_d0);
                        errors = errors + 1;
                    end
                end
            end
        end
        if (errors == 0)
            $display("PASS: All 512 combinations (00~31) verified cleanly!");
        else
            $display("FAIL: %0d errors found!", errors);
        $stop;
    end
endmodule
