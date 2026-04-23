`timescale 1ns/1ns
module tb9();
reg clk,rst,d;
wire master,q;
master_slave_ff uut(clk,rst,d,master,q);
initial
begin
clk=0;
forever #5 clk=~clk;
end
initial
begin
$dumpfile("master_slave_ff.vcd");
$dumpvars(0, tb9);
$monitor("Time=%0t | clk=%b | rst=%b | d=%b | master=%b | q=%b", $time, clk, rst, d, master, q);
d=1; rst=1; #10;
d=1; rst=0; #5;
d=1; rst=1; #10;
d=0; rst=1; #10;
d=1; rst=1; #10;
d=0; rst=1; #10;
d=1; rst=1; #10;
$finish;
end
endmodule
