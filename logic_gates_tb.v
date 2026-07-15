module logic_gates_tb;
reg a,b;
wire c,d,e,f,g,h;
logic_gates uut(
   .a(a),
	.b(b),
	.c(c),
	.d(d),
	.e(e),
	.f(f),
	.g(g),
	.h(h)
);
initial begin 
  $monitor("%b %b | %b %b %b %b %b %b", a,b,c,d,e,f,g,h);
  a = 0; b = 0;
  #10 a = 0; b = 1;
  #10 a = 1; b = 0;
  #10 a = 1; b = 1;
  #10 $finish;
end
endmodule
