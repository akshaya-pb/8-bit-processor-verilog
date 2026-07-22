module control_unit (

    input [2:0] opcode,

    output reg [2:0] alu_sel,
    output reg reg_write,
    output reg mem_read,
    output reg mem_write,
    output reg jump

);

always @(*) begin

    // Default safe values
    alu_sel   = 3'b000;
    reg_write = 1'b0;
    mem_read  = 1'b0;
    mem_write = 1'b0;
    jump      = 1'b0;

    case(opcode)

        // ADD
        3'b000: begin
            alu_sel   = 3'b000;
            reg_write = 1'b1;
        end

        // SUB
        3'b001: begin
            alu_sel   = 3'b001;
            reg_write = 1'b1;
        end

        // AND
        3'b010: begin
            alu_sel   = 3'b010;
            reg_write = 1'b1;
        end

        // OR
        3'b011: begin
            alu_sel   = 3'b011;
            reg_write = 1'b1;
        end

        // LOAD
        3'b100: begin
            mem_read  = 1'b1;
            reg_write = 1'b1;
        end

        // STORE
        3'b101: begin
            mem_write = 1'b1;
        end

        // JUMP
        3'b110: begin
            jump = 1'b1;
        end

        // NOP / Undefined
        default: begin
            alu_sel   = 3'b000;
            reg_write = 1'b0;
            mem_read  = 1'b0;
            mem_write = 1'b0;
            jump      = 1'b0;
        end

    endcase

end

endmodule