module pc (
    
    input reset,
    input jump,
    input clk,
    input [7:0] jump_addr,
    output reg [7:0] pc
);
always @(posedge clk)
    begin
        if(reset==1) pc <= 0;
        else if (jump==1) pc <= jump_addr;
        else pc <= pc + 1;
    end

endmodule