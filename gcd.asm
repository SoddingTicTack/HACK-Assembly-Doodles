//Alexander 234001013

// File name: gcd.asm

// This program calculates the greatest common divisor (gcd) of two given 
// non-negative integers, which are stored in RAM[0] (R0) and RAM[1] (R1). 
// The gcd is stored in RAM[2] (R2).



// Put your code below this line

@0
D=M

@num1
M=D

@1
D=M

@num2
M=D

@IfBZero
D;JEQ

@0
D=M

@IfAZero
D;JEQ

@Euclidean
0;JMP

(Euclidean)

@num1
D=M

@IfAZero
D;JEQ

@lessThan
M=D

@num2
D=M

@IfBZero
D;JEQ

@lessThan
M=M-D

@lessThan
D=M

@Switch
D;JLT

@Equal
D;JEQ

@num1
D=M

@Remainder
0;JMP

(Remainder)

@num1
M=D

@num1
D=M

@num2
D=D-M

@Remainder
D;JGT

@Euclidean
0;JMP

(Switch)

@num1
D=M

@buffer
M=D

@num2
D=M

@num1
M=D

@buffer
D=M

@num2
M=D

@Euclidean
0;JMP

(IfAZero)

@num2
D=M

@2
M=D

@END
0;JMP

(IfBZero)

@num1
D=M

@2
M=D

@END
0;JMP

(Equal)

@num1
D=M

@2
M=D

@END
0;JMP

(END)
