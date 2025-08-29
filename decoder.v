module decoder_3_to_8_with_enable (
    input  [2:0] in,
    input        en,
    output reg [7:0] out
);

    always @(*) begin
        if (en) begin
            out = 1'b1 << in;
        end else begin
            out = 8'b00000000;
        end
    end

endmodule


module decoder_2_to_4 (
    input  [1:0] in,
    output reg [3:0] out
);

    always @(*) begin
        case (in)
            2'b00: out = 4'b0001;
            2'b01: out = 4'b0010;
            2'b10: out = 4'b0100;
            2'b11: out = 4'b1000;
            default: out = 4'b0000;
        endcase
    end

endmodule


module decoder_5_to_32 (
    input  [4:0] I,
    output [31:0] Y
);

    wire [3:0] enable_signals;

    decoder_2_to_4 d24_inst (
        .in(I[4:3]),
        .out(enable_signals)
    );

    decoder_3_to_8_with_enable d38_0 (
        .in(I[2:0]),
        .en(enable_signals[0]),
        .out(Y[7:0])
    );

    decoder_3_to_8_with_enable d38_1 (
        .in(I[2:0]),
        .en(enable_signals[1]),
        .out(Y[15:8])
    );

    decoder_3_to_8_with_enable d38_2 (
        .in(I[2:0]),
        .en(enable_signals[2]),
        .out(Y[23:16])
    );

    decoder_3_to_8_with_enable d38_3 (
        .in(I[2:0]),
        .en(enable_signals[3]),
        .out(Y[31:24])
    );

endmodule


module tb_decoder;

    reg  [4:0] test_in;
    wire [31:0] test_out;
    reg  [31:0] expected_out;
    
    reg error_flag;
    
    integer i;

    decoder_5_to_32 dut (
        .I(test_in),
        .Y(test_out)
    );

    initial begin
        $display("Starting 5-to-32 Decoder Testbench...");
        error_flag = 0;

        for (i = 0; i < 32; i = i + 1) begin
            test_in = i;
            
            expected_out = 1'b1 << i;
            
            #10;
            
            if (test_out !== expected_out) begin
                $display("TC FAILED: Input = %0d, Expected = %h, Got = %h",
                         test_in, expected_out, test_out);
                error_flag = 1;
            end
        end

        if (error_flag == 0) begin
            $display("--------------------------");
            $display("all tcs passed");
            $display("--------------------------");
        end else begin
            $display("--------------------------");
            $display("One or more test cases failed.");
            $display("--------------------------");
        end
        
        $finish;
    end

endmodule
