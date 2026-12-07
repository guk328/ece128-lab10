`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module cu ( 

input clk, reset,
  input [2:0] adr1,
  input [2:0] adr2,
  output reg w_rf,
  output reg [2:0] adr,
  output reg DA,SA,SB,
  output reg [2:0] st_out,
  //output reg done,
  output reg w_ram
);

   
  
parameter S0_idle = 0 , S1_send_adr1 = 1 , S2_send_adr2 = 2 ,S3_multiply = 3 ,S4_write_ram = 4,S5_read_ram=5 ;
reg [2:0] PS,NS ;

    always@(posedge clk or posedge reset)
        begin
            if(reset)
                PS <= S0_idle;   
            else    
                PS <= NS ;
        end  


		  

    always@(*)
        begin 
            
            case(PS)
				S0_idle:begin
				NS = S1_send_adr1;
                w_rf <= 1'b0;
                w_ram <= 1'b0;
				st_out <= S0_idle;
				adr <= 3'b000;
				DA <= 1'b0;
				SA <= 1'b0;
				SB <= 1'b1;
				end
				
				S1_send_adr1:begin	
				w_rf <= 1'b1;
				adr<= adr1;
				DA <= 1'b0;
				SA <= 1'b0;
				SB <= 1'b1;
				st_out <= S1_send_adr1;
				NS = S2_send_adr2;
				w_ram <= 1'b0;
				end
				
				S2_send_adr2:begin
				w_rf <= 1'b1;
				adr<= adr2;
				NS = S3_multiply;
				DA <= 1'b1;
				SA <= 1'b0;
				SB <= 1'b1;
                st_out <= S2_send_adr2;
				w_ram <= 1'b0;
			    end
			
		        S3_multiply: begin
				NS = S4_write_ram;
                st_out <= S3_multiply;
				w_ram<= 1'b0;
				w_rf <= 1'b0;
				adr <= 3'b000;
				DA <= 1'b0;
				SA <= 1'b0;
				SB <= 1'b1;
			    end

                S4_write_ram: begin
                st_out <= S4_write_ram;
				NS = S5_read_ram;
				w_ram <= 1'b1;
				w_rf <= 1'b0;
				adr <= 3'b000;
				DA <= 1'b0;
				SA <= 1'b0;
				SB <= 1'b1;
				end
				
				S5_read_ram: begin
                w_ram<= 1'b0;
                st_out <= S5_read_ram;
				w_rf <= 1'b0;
				adr <= 3'b000;
				DA <= 1'b0;
				SA <= 1'b0;
				SB <= 1'b1;
				if(!reset) begin
				NS = S5_read_ram;
				end
				else begin
				NS = S0_idle;
				end
				end
				default: begin
				NS = S0_idle;
				w_rf <= 1'b0;
				w_ram <= 1'b0;
				st_out <= S0_idle;
				adr <= 3'b000;
				DA <= 1'b0;
				SA <= 1'b0;
				SB <= 1'b1;
				end
				endcase
				end
				
			

endmodule