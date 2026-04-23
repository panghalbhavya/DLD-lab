`timescale 1ns/1ns
module tb3();
reg[3:0]in;
wire p;
even_parity_gen uut(.p(p),.in(in));
initial
begin
$dumpfile("even_parity.vcd");
$dumpvars(0, tb3);
$monitor("Time=%0t | in=%b | p=%b", $time, in, p);
in=4'b1010; #10;
in=4'b1110; #10;
in=4'b0101; #10;
in=4'b1011; #10;
$finish;
end
endmodule
