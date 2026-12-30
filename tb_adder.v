// Simple Testbench for 4-bit Ripple Carry Adder
// Tries a few sample additions and prints the answers clearly.

`timescale 1ns/1ps

module tb_adder;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;

    // Connect our adder circuit
    ripple_carry_adder_4bit uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        // Save waveform for GTKWave
        $dumpfile("adder.vcd");
        $dumpvars(0, tb_adder);

        $display(" a  +  b  + cin = cout  sum (decimal total)");
        $display("--------------------------------------------");

        // Test 1: 0 + 0 + 0 = 0
        a = 4'd0; b = 4'd0; cin = 1'b0; #10;
        $display("%2d  + %2d  +  %b  =  %b    %2d  (%2d)", a, b, cin, cout, sum, {cout, sum});

        // Test 2: 3 + 5 + 0 = 8
        a = 4'd3; b = 4'd5; cin = 1'b0; #10;
        $display("%2d  + %2d  +  %b  =  %b    %2d  (%2d)", a, b, cin, cout, sum, {cout, sum});

        // Test 3: 7 + 8 + 0 = 15
        a = 4'd7; b = 4'd8; cin = 1'b0; #10;
        $display("%2d  + %2d  +  %b  =  %b    %2d  (%2d)", a, b, cin, cout, sum, {cout, sum});

        // Test 4: 9 + 7 + 0 = 16 (carry out = 1, sum = 0)
        a = 4'd9; b = 4'd7; cin = 1'b0; #10;
        $display("%2d  + %2d  +  %b  =  %b    %2d  (%2d)", a, b, cin, cout, sum, {cout, sum});

        // Test 5: 15 + 15 + 1 = 31 (maximum possible)
        a = 4'd15; b = 4'd15; cin = 1'b1; #10;
        $display("%2d  + %2d  +  %b  =  %b    %2d  (%2d)", a, b, cin, cout, sum, {cout, sum});

        $finish;
    end
endmodule
