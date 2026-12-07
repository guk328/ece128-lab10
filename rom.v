`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module rom (output_ROM_data, ROM_addr);
    output reg [3:0] output_ROM_data;
    input [2:0] ROM_addr;
    reg [3:0] mem[0:7]; //8 words, 4 bit each
    initial begin
        $readmemb("rom_memory.mem", mem);
    end
    always @(ROM_addr) begin
        case (ROM_addr)
             3'd0: output_ROM_data = mem[0]; //0
             3'd1: output_ROM_data = mem[1]; //12
             3'd2: output_ROM_data = mem[2]; //6
             3'd3: output_ROM_data = mem[3]; //7
             3'd4: output_ROM_data = mem[4]; //8
             3'd5: output_ROM_data = mem[5]; //1
             3'd6: output_ROM_data = mem[6]; //13
             3'd7: output_ROM_data = mem[7]; //14
        endcase 
    end
endmodule