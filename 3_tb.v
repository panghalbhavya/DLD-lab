`timescale 1ns/1ns
module tb6( );
reg s,r;
wire q,qo;
srlatch_nand uut(s,r,q,qo);
initial
begin
$dumpfile("srlatch_nand.vcd");
$dumpvars(0, tb6);
$monitor("Time=%0t | s=%b r=%b | q=%b qo=%b", $time, s, r, q, qo);
s=0; r=0; #10
s=0; r=1; #10
s=1; r=0; #10
s=1; r=1; #10
s=0; r=0; #10
s=1; r=0; #10
s=0; r=1; #10
s=1; r=1; #10
$finish;
end
endmodule