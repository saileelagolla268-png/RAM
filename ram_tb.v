`timescale 1ns/1ps

module ram_tb;

reg clk;
reg we;
reg [3:0] addr;
reg [7:0] data_in;
wire [7:0] data_out;

// Instantiate RAM
ram uut (
    .clk(clk),
    .we(we),
    .addr(addr),
    .data_in(data_in),
    .data_out(data_out)
);

// Clock Generation
always #5 clk = ~clk;

initial
begin
    clk = 0;
    we = 0;
    addr = 0;
    data_in = 0;

    // Write 55 to Address 0
    #10;
    we = 1;
    addr = 4'd0;
    data_in = 8'h55;

    // Write AA to Address 1
    #10;
    addr = 4'd1;
    data_in = 8'hAA;

    // Stop Writing
    #10;
    we = 0;

    // Read Address 0
    addr = 4'd0;
    #10;
    $display("Address 0 = %h", data_out);

    // Read Address 1
    addr = 4'd1;
    #10;
    $display("Address 1 = %h", data_out);

    // Finish Simulation
    #10;
    $finish;
end

endmodule