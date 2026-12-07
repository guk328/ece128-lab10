`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module Multiplier_top_tb();
    reg clk, reset;
    reg [2:0] addr1_ROM, addr2_ROM, addr_RAM;
    wire [7:0] result;

    Multiplier_top DUT(.clk(clk), .reset(reset), .addr1_ROM(addr1_ROM), .addr2_ROM(addr2_ROM), .addr_RAM(addr_RAM), .result(result));

    always #5 clk = ~clk;
    initial
        begin
            $display("addr1_ROM | addr2_ROM | addr_RAM | result");
            $monitor("%d | %d | %d | %d", addr1_ROM, addr2_ROM, addr_RAM, result);
            clk = 1'b0; reset = 1'b1; addr1_ROM = 3'd1; addr2_ROM = 3'd2; addr_RAM = 3'd0; #20; //12 * 6 = 72
            reset = 1'b0; #100;

            reset = 1'b1; addr1_ROM = 3'd3; addr2_ROM = 3'd4; addr_RAM = 3'd1; #20; //7 * 8 = 56
            reset = 1'b0; #100;

            reset = 1'b1; addr1_ROM = 3'd6; addr2_ROM = 3'd7; addr_RAM = 3'd2; #20; //13 * 14 = 182
            reset = 1'b0; #100;

            reset = 1'b1; addr1_ROM = 3'd0; addr2_ROM = 3'd5; addr_RAM = 3'd3; #20; //0 * 1 = 0
            reset = 1'b0; #100;
        end

    initial begin
        $dumpfile("dump.vcd"); //record waveform
        $dumpvars(1); //display signals in tb
    end

endmodule