module processor_tb;

// Signal declarations
reg clk;
reg reset;

// Instantiate Processor
processor uut (
    .clk(clk),
    .reset(reset)
);

// Clock Generation
initial begin
    clk = 1'b0;
end

always #5 clk = ~clk;

// Test Sequence
initial begin

    // Dump waveform
    $dumpfile("processor.vcd");
    $dumpvars(0, processor_tb);

    // Initialize reset
    reset = 1'b1;    #10;

    // Release reset
    reset = 1'b0;#100;

    // End simulation
    $finish;

end

// Monitor Processor Internal Signals
initial begin

    $monitor(
        "TIME=%0t | PC=%d | INSTR=%b | ALU_SEL=%b | ALU_RESULT=%d | REG_WRITE=%b",
        $time,
        uut.pc_addr,
        uut.instr,
        uut.alu_select,
        uut.alu_result,
        uut.reg_write
    );

end

endmodule