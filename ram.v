//======================================================
// Single Port RAM
// Data Width : 8 bits
// Address Width : 4 bits (16 Locations)
//======================================================

module ram(
    input clk,
    input we,
    input [3:0] addr,
    input [7:0] data_in,
    output [7:0] data_out
);

reg [7:0] memory [15:0];

// Synchronous Write
always @(posedge clk)
begin
    if (we)
        memory[addr] <= data_in;
end

// Asynchronous Read
assign data_out = memory[addr];

endmodule