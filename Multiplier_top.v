`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module Multiplier_top(input clk, reset, 
                input [2:0] addr1_ROM, addr2_ROM, addr_RAM, 
                output [7:0] result);
            
    wire w_rf, DA, SA, SB, w_ram;
    wire [2:0] adr, st_out;
    wire [3:0] ROM_data, A, B;
    wire [7:0] product;

    cu uut0(.clk(clk), .reset(reset), .adr1(addr1_ROM), .adr2(addr2_ROM), .w_rf(w_rf), .adr(adr), .DA(DA), .SA(SA), .SB(SB), .st_out(st_out), .w_ram(w_ram));
    rom uut1(.ROM_addr(adr), .output_ROM_data(ROM_data));
    RF uut2(.A(A), .B(B), .SA(SA), .SB(SB), .D(ROM_data), .DA(DA), .W(w_rf), .rst(reset), .clk(clk));
    combinational_mult uut3(.a(A), .b(B), .p(product));
    ram uut4(.i_clk(clk), .i_rst(reset), .i_write_en(w_ram), .save_to_file(1'b0), .i_addr(addr_RAM), .i_write_data(product), .o_read_data(result));
endmodule