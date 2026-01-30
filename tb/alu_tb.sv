module alu_tb;

    logic signed [31:0] in_a, in_b;
    logic signed[2:0] func3;
    logic signed[6:0] func7;
    logic signed [BW-1:0] out;
    logic sigend[2:0] flags;

alu dut (
    .in_a(in_a),
    .in_b(in_b),
    .func3(func3),
    .func7(func7)
);

 initial begin
//add
    in_a = -2; in_b = 8; func3 = 0; func7 = 0;
    #10;

    in_a = 2; in_b = 10; func3 = 0; func7 = 0;
    #10;

    in_a = -9; in_b = -5; func3 = 0; func7 = 0;
    #10;

//sub
    in_a = 10; in_b = 9; func3 = 0; func7 = 7'b0100000;
    #10;

    in_a = -10; in_b = 9; func3 = 0; func7 = 7'b0100000;
    #10;

    in_a = -10; in_b = -9; func3 = 0; func7 = 7'b0100000;
    #10;

    in_a = 10; in_b = -9; func3 = 0; func7 = 7'b0100000;
    #10;

//bit-and
    in_a = 32'b101010111; in_b = 32'b111000110; func3 = 3'b111; func7 = 0;
    #10;


    $finish;
  end

endmodule










