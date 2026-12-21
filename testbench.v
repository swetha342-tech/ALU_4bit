module tb_alu_4bit;
  reg [3:0] a;
  reg [3:0] b;
  reg [3:0] opcode;
  wire [3:0] result;
  alu_4bit dut ( .a(a), .b(b), .opcode(opcode), .result(result) );
  initial begin 
    $dumpfile("waveform.vcd");
    $dumpvars(0,tb_alu_4bit);
    $monitor("time=0%t | a=%b b=%b opcode=%b result=%b",$time,a,b,opcode,result);
    
    a=4'b0101; b=4'b0011; opcode=4'b0000; #10;

    // SUB
    a=4'b0101; b=4'b0011; opcode=4'b0001; #10;

    // AND
    a=4'b0101; b=4'b0011; opcode=4'b0010; #10;

    // OR
    a=4'b0101; b=4'b0011; opcode=4'b0011; #10;

    // XOR
    a=4'b0101; b=4'b0011; opcode=4'b0100; #10;

    // NOT
    a=4'b0101; b=4'b0000; opcode=4'b0101; #10;

    // Shift Left
    a=4'b0101; b=4'b0000; opcode=4'b0110; #10;

    // Shift Right
    a=4'b1010; b=4'b0000; opcode=4'b0111; #10;
    $finish;

end

endmodule
