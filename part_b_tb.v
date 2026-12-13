`timescale 1ns / 1ps

module part_b_tb();
    reg sw0, sw1, sw2, sw3;
    reg sw4, sw5, sw6, sw7;
    reg cin;
    wire s0, s1, s2, s3, cout;
    wire led_sw0, led_sw1, led_sw2, led_sw3, led_sw4, led_sw5, led_sw6, led_sw7;

    part_b_wrapper UUT (
        .sw0(sw0), .sw1(sw1), .sw2(sw2), .sw3(sw3),
        .sw4(sw4), .sw5(sw5), .sw6(sw6), .sw7(sw7),
        .cin(cin),
        .s0(s0), .s1(s1), .s2(s2), .s3(s3), .cout(cout),
        .led_sw0(led_sw0), .led_sw1(led_sw1), .led_sw2(led_sw2), .led_sw3(led_sw3),
        .led_sw4(led_sw4), .led_sw5(led_sw5), .led_sw6(led_sw6), .led_sw7(led_sw7)
    );

    initial begin
        // 3 + 5 + 0 = 8 (01000)
        {sw3, sw2, sw1, sw0} = 4'd3; {sw7, sw6, sw5, sw4} = 4'd5; cin = 0; #50;
        // 7 + 8 + 0 = 15 (01111)
        {sw3, sw2, sw1, sw0} = 4'd7; {sw7, sw6, sw5, sw4} = 4'd8; cin = 0; #50;
        // 9 + 9 + 1 = 19 (10011)
        {sw3, sw2, sw1, sw0} = 4'd9; {sw7, sw6, sw5, sw4} = 4'd9; cin = 1; #50;
        // 15 + 15 + 1 = 31 (11111)
        {sw3, sw2, sw1, sw0} = 4'd15; {sw7, sw6, sw5, sw4} = 4'd15; cin = 1; #50;
        $stop;
    end
endmodule
