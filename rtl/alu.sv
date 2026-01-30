//the alu can do add/sub/shift/compare/bit-wise and/or
module alu #(
    BW = 32
) (
    input logic signed [BW-1:0] in_a,
    input logic signed [BW-1:0] in_b,
    input logic [2:0] func3,
    input logic [6:0] func7,
    output logic signed [BW-1:0] out,
    output logic [2:0] flags // {overflow, negative, zero}
);
	
    always_comb begin
        out = '0;
        flags[2] = 1'b0; //for overflow detection:0 0 1, 1 1 0(add), 1 0 0, 0 1 1
        case (func3)
            3'b000: if(func7 == 7'b0) begin
                      out = in_a + in_b;
                      flags[2] = (in_a[BW-1] && in_b[BW-1] && !out[BW-1]) || //to include 2 circumstance
                                 (!in_a[BW-1] && !in_b[BW-1] && out[BW-1]);
                  end else if(func7 == 7'b0100000) begin
                      out = in_a - in_b;
                      flags[2] = (!in_a[BW-1] && in_b[BW-1] && out[BW-1]) || 
                                 (in_a[BW-1] && !in_b[BW-1] && !out[BW-1]);
                  end
            3'b010: out = in_a < in_b; //signed
            3'b011: out = {1'b0, in_a} < {1'b0, in_b}; // unsigned, convert both to unsigend
            3'b100: out = in_a ^ in_b;
            3'b001: out = in_a << in_b;
            3'b101: if(func7 == 7'd0)
                      out = in_a >> in_b; //logic
                    else
                      out = in_a >>> in_b;//arithmetic
            3'b110: out = in_a | in_b; //bit or
            3'b111: out = in_a & in_b; //bit and
            default: out = '0;
        endcase
    end

	assign flags[1] = out[BW-1]; //for sign bit
	assign flags[0] = ~|out; //for 0-detection
endmodule





