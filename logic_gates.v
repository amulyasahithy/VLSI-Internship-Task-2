module logic_gates(a,b,c,d,e,f,g,h);
input a,b;
output c,d,e,f,g,h;
and(c,a,b);
or(d,a,b);
nand(e,a,b);
nor(f,a,b);
not(g,a);
xor(h,a,b);
endmodule

