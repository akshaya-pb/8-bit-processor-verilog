module instruction_memory (

    input  [7:0] addr,
    output [7:0] instruction

);

    // 256 locations, each 8 bits wide
    reg [7:0] instr_mem [0:255];

    // Initialize instruction memory
    initial begin

        // Example instructions
        instr_mem[0] = 8'b00000010;
        instr_mem[1] = 8'b00100100;
        instr_mem[2] = 8'b01000110;
        instr_mem[3] = 8'b01100010;
        instr_mem[4] = 8'b00000100;
        instr_mem[5] = 8'b00100110;
        instr_mem[6] = 8'b01000010;
        instr_mem[7] = 8'b01100100;
        instr_mem[8] = 8'b00000110;
        instr_mem[9] = 8'b00100010;
        instr_mem[10] = 8'b01000100;

    end

    // Combinational read
    assign instruction = instr_mem[addr];

endmodule