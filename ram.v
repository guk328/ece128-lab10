`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module ram (i_clk, i_rst, i_write_en, save_to_file, i_addr, i_write_data, o_read_data);
    parameter DATA_W = 8;
    parameter SIZE = 8;
    parameter ADDR_W = 3;
    
    input i_clk, i_rst, i_write_en;
    input [ADDR_W-1:0] i_addr;
    input [DATA_W-1:0] i_write_data;
    input save_to_file;
    output reg [DATA_W-1:0] o_read_data;
    
    reg[DATA_W-1:0] mem[0:SIZE-1]; //8 words, 8 bit each
    integer i; //loop iterator
    
    
    always @(posedge i_clk) begin
        if (i_rst) begin //reset bits to zero
            for (i=0; i<SIZE; i=i+1) begin //replaces <=
                mem[i] <= 0;
            end
            o_read_data <= 0;
        end
        else begin
            if (i_write_en) //write to the location indicated by input address
                mem[i_addr] <= i_write_data;
            else //read from word indicated by address
                o_read_data <= mem[i_addr];
            if (save_to_file)
                $writememb("ram_memory.mem", mem); //binary
        end
    end
endmodule