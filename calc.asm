//Alexander Slack

// File name: calc.asm

// The program develops a calculator application. 
// The operands a and b are integer numbers stored in RAM[0] (R0) and RAM[1] (R1), respectively.
// The operation choice c is stored in RAM[2] (R2), respectively
// if c == 1, do a + b
// if c == 2, do a - b
// if c == 3, do a * b
// if c == 4, do a / b
// For Addition and Subtraction operations the operands a and b can be positive or negative.
// For Multiplication operation only ONE operand can be negative.
// For Division operation BOTH operands must be positive and must be greater than 0.
// Store the final result (quotient for Division) in RAM[3] (R3). Only the Division operation 
// stores the remainder in RAM[4] (R4).


// Put your code below this line

@2
M=M-1

@2
D=M

@4
M=0

@3
M=0

@Addition
D;JEQ

@2
M=M-1

@2
D=M

@Subtraction
D;JEQ

@2
M=M-1

@2
D=M

@Multiplication
D;JEQ

@Division
0;JMP

(Addition)

@0
D=M

@3
M=D

@1
D=M

@3
M=M+D

@END
0;JMP

(Subtraction)

@0
D=M

@3
M=D

@1
D=M

@3
M=M-D

@END
0;JMP

(Multiplication)

@0
D=M

@counter
M=D

@multiplyPos
D;JGT

@multiplyNeg
D;JLT

@3
M=0

@END
0;JMP

(multiplyPos)

@counter
M=M-1

@1
D=M

@3
M=M+D

@counter
D=M

@END
D;JEQ

(multiplyNeg)

@1
D=M

@doubleNeg
D;JLT

@counter
M=M+1

@1
D=M

@3
M=M-D

@counter
D=M

@END
D;JEQ

(Division)

@0
D=M

(Remainder)

@4
M=D

@4
D=M

@1
D=D-M

@Remainder
D;JGE

@3
M=0

@0
D=M

@buffer
M=D

(Divide)

@1
D=M

@buffer
M=M-D

@buffer
D=M

@END
D;JLT

@3
M=M+1

@Divide
0;JMP

(doubleNeg)

@1024
M=0

@1024
M=M-1

(END)



