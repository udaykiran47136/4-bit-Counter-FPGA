`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 07:56:13
// Design Name: 
// Module Name: Counter_4bit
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


module Counter_4bit(
    input clk,
    input reset,
    output reg [3:0] count
);

    // Two-stage reset synchronizer
    (* ASYNC_REG = "TRUE" *)
    reg reset_meta = 1'b1;

    (* ASYNC_REG = "TRUE" *)
    reg reset_sync = 1'b1;

    always @(posedge clk) begin
        reset_meta <= reset;
        reset_sync <= reset_meta;
    end

    // 4-bit synchronous up counter
    always @(posedge clk) begin
        if (reset_sync)
            count <= 4'b0000;
        else
            count <= count + 1'b1;
    end

endmodule