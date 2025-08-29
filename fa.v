module full_adder(a, b, cin, sum, cout); 
	input wire a, b, cin; 
	output wire sum, cout; 

	assign sum = a ^ b ^ cin; 
	assign cout = (a & b) | (b & cin) | (a & cin); 
	
endmodule


module main; 
	reg a, b, cin; 
	wire sum, cout; 

	full_adder fa1(
		.a(a), 
		.b(b), 
		.cin(cin), 
		.sum(sum), 
		.cout(cout)
	);

	initial begin
		$monitor("Begin"); 

		#10
		a = 0; b = 0; cin = 0; 

		#10
		a = 0; b = 0; cin = 1; 

		#10
		a = 0; b = 1; cin = 0; 

		#10
		a = 0; b = 1; cin = 1; 

		#10
		a = 1; b = 0; cin = 0; 

		#10
		a = 1; b = 0; cin = 1; 

		#10
		a = 1; b = 1; cin = 0; 

		#10
		a = 1; b = 1; cin = 1; 
	end

	always @(a or b or cin) begin
		$monitor("Sum = %b | Carry = %b", sum, cout); 
	end

endmodule
