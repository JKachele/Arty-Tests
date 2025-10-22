`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/19/2025 11:58:24 AM
// Design Name: 
// Module Name: Counter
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


module Counter(
        input CLK,
        input RESET,
        output [3:0] LED,
        output [7:0] PMOD_LEDS
);

wire clk;
wire resetn;

reg [7:0] counter;

assign LED = counter[7:4];
assign PMOD_LEDS = counter;

reg countDir;
always @(posedge clk or posedge resetn) begin
        // Reset counter
        if (resetn == 1'b1) begin
                counter <= 8'b0;
                countDir <= 1'b0;
        end else if (countDir == 1'b0) begin
                if (counter == 8'b11111111) begin
                        countDir <= 1'b1;
                        counter <= counter - 1'b1;
                end else begin
                        counter <= counter + 1'b1;
                end
        end else begin
                if (counter == 8'b0) begin
                        countDir <= 1'b0;
                        counter <= counter + 1'b1;
                end else begin
                        counter <= counter - 1'b1;
                end
        end
end

Clockworks #(
        .SLOW(21)
) CW(
        .CLK(CLK),
        .RESET(RESET),
        .clk(clk),
        .resetn(resetn)
);

initial begin
        counter <= 8'b0;
        countDir <= 1'b0;
end

endmodule
