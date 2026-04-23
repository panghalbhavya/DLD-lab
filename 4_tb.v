`timescale 1ns/1ns
module tb11( );
reg d,en;
wire q;
d_latch uut(d,en,q);
initial
begin
$dumpfile("d_latch.vcd");
$dumpvars(0, tb11);
$monitor("Time=%0t | d=%b en=%b | q=%b", $time, d, en, q);
d=0; en=0; #5;
d=1; en=1; #10;
d=0; #5;
d=1; #5;
en=0; d=0; #5;
d=1; #5;
en=1; d=0; #5;
d=1; #5;
$finish;
end
endmodule