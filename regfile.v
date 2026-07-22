module register_file (
    input [1:0] rs1,
    input [1:0] rs2,
    input [1:0] rd,
    input [7:0] write_data,
    input reg_write,
    input clk,
    output wire [7:0] read_data1, read_data2
);

reg[7:0] regfile [0:3];

initial 
    begin
        regfile[0]= 8'b00100101 ; //37
        regfile[1]= 8'b10010010 ; //146
        regfile[2]= 8'b00111001 ; //57
        regfile[3]= 8'b10110000 ; //176
    end
//read
assign read_data1 = regfile[rs1];
assign read_data2 = regfile[rs2];

//write
always @(posedge clk)
    begin
        if(reg_write==1)
        regfile[rd] <= write_data;
    end

endmodule