module full_adder_tb;

reg a, b, cin;
wire sum, carry;

full_adder_ uut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .carry(carry)
);
initial begin
    $display("A B Cin | Sum Carry");
    $monitor("%b %b %b | %b %b", a, b, cin, sum, carry);

    a = 0; b = 0; cin = 0;
    #10 a = 0; b = 0; cin = 1;
    #10 a = 0; b = 1; cin = 0;
    #10 a = 0; b = 1; cin = 1;
    #10 a = 1; b = 0; cin = 0;
    #10 a = 1; b = 0; cin = 1;
    #10 a = 1; b = 1; cin = 0;
    #10 a = 1; b = 1; cin = 1;
    #10 $finish;
end

endmodule