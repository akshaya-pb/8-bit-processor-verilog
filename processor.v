module processor (
    input clk,
    input reset

);

wire [7:0] pc_addr;
wire [7:0] instr;
wire jmp;
wire [2:0] alu_select;
wire [7:0] operand1;
wire [7:0] operand2;
wire [7:0] alu_result;
wire reg_write;
wire mem_read;
wire mem_write;

pc pc_inst (
    .reset(reset),// 
    .jump(jmp),//
    .clk(clk),//
    .jump_addr(8'b00000000),//we dont hv smthg to generate jumpaddr
    .pc(pc_addr)//
);

instruction_memory imem_inst (
    .addr(pc_addr),//
    .instruction(instr)//
);

control_unit cntr_inst (
    .opcode(instr[7:5]),//
    .alu_sel(alu_select),//
    .reg_write(reg_write),//
    .mem_read(mem_read),// we hv no data memory as of now, just declare it in the top module
    .mem_write(mem_write),
    .jump(jmp)//
);

register_file reg_inst (
    .rs1(2'b00),//width mismatch corrected
    .rs2(instr[2:1]),//
    .rd(instr[4:3]),//
    .write_data(alu_result),//
    .clk(clk),//
    .read_data1(operand1),//
    .read_data2(operand2),//
    .reg_write(reg_write)//
);

ALU alu_inst (
    .A(operand1),//
    .B(operand2),//
    .ALU_Sel(alu_select),//
    .Result(alu_result)//
);


endmodule

//due to isa issue i go with 4 register