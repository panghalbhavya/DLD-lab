`timescale 1ns/1ns
module tb5();
reg s,r;
wire q, qo;
srlatch_nor uut(s,r,q,qo);
initial
begin
$dumpfile("srlatch.vcd");
$dumpvars(0, tb5);
$monitor("Time=%0t | s=%b r=%b | q=%b qo=%b", $time, s, r, q, qo);
s=0; r=0; #10;
s=0; r=1; #10;
s=1; r=0; #10;
s=1; r=1; #10;
$finish;
end
endmodule