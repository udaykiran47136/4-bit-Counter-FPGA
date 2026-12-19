`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 08:06:18
// Design Name: 
// Module Name: Counter_4bit_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module Counter_4bit_tb;

    reg clk;
    reg reset;
    wire [3:0] count;

    Counter_4bit uut (
        .clk(clk),
        .reset(reset),
        .count(count)
    );

    initial clk = 0;

    always #5 clk = ~clk;

    initial begin
        reset = 1;
        #20;
        reset = 0;
        #200;
        $finish;
    end

endmodule
