module mux4x1 (
	input wire a, b, c, d, 
	input wire s1, s2, 
	output reg y
);
	always @(s1 or s2) begin
		case ({s1, s2})
			2'b00: y = a; 
			2'b01: y = b; 
			2'b10: y = c; 
			2'b11: y = d; 
			default: y = 1'bx;
		endcase
	end
endmodule


module main; 
	reg a, b, c, d, s1, s2; 
	wire y; 

	mux4x1 m1(
		.a(a), 
		.b(b), 
		.c(c), 
		.d(d), 
		.s1(s1), 
		.s2(s2), 
		.y(y)
	);


	initial begin 
		$monitor("Time = %0t", $time);
		a = 1; b = 0; c = 1; d = 0; 
		s1 = 0; s2 = 0; 
		
		#10
		s1 = 0; s2 = 1; 

		#10 
		s1 = 1; s2 = 0; 

		#10 
		s1 = 1; s2 = 1; 

		#20
		$finish; 
	end

	always @(*) begin 
		$monitor("y = %d", y); 
	end 



endmodule
