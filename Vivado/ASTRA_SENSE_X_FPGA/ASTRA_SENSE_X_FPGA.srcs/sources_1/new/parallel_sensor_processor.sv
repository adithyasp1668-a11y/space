`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 08:15:12
// Design Name: 
// Module Name: parallel_sensor_processor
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



module parallel_sensor_processor (
    input  logic       clk,
    input  logic       resetn,
    input  logic [3:0] zone_in,
    output logic [3:0] zone_broken,
    output logic       any_damage
);

    logic [3:0] sync_stage1;
    logic [3:0] sync_stage2;

    // Four independent input synchronizers
    always_ff @(posedge clk) begin
        if (!resetn) begin
            sync_stage1 <= 4'b0000;
            sync_stage2 <= 4'b0000;
        end else begin
            sync_stage1 <= zone_in;
            sync_stage2 <= sync_stage1;
        end
    end

    // Four zones evaluated in parallel
    assign zone_broken = sync_stage2;
    assign any_damage = |sync_stage2;

endmodule

