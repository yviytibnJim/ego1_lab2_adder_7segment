`timescale 1ns / 1ps

module part_a_tb();
    reg v0, v1, v2, v3;
    wire d1_0, d1_1, d1_2, d1_3, d1_4, d1_5, d1_6;
    wire d0_0, d0_1, d0_2, d0_3, d0_4, d0_5, d0_6;
    wire seg_d1, seg_d0;

    part_a_wrapper UUT (
        .v0(v0), .v1(v1), .v2(v2), .v3(v3),
        .d1_0(d1_0), .d1_1(d1_1), .d1_2(d1_2), .d1_3(d1_3), .d1_4(d1_4), .d1_5(d1_5), .d1_6(d1_6),
        .d0_0(d0_0), .d0_1(d0_1), .d0_2(d0_2), .d0_3(d0_3), .d0_4(d0_4), .d0_5(d0_5), .d0_6(d0_6),
        .seg_d1(seg_d1), .seg_d0(seg_d0)
    );

    integer i;
    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            {v3, v2, v1, v0} = i[3:0];
            #50;
        end
        $stop;
    end
endmodule
