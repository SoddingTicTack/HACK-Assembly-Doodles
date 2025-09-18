//Alexander Slack

// File name: palin.asm

// The program develops a Palindrome checker application. 
// The input to the program is a 5 digit integer A and is stored in RAM[0] (R0).
// A helper value of 10 is stored in RAM[8] (R8) by virtue of the tst file command.
// Number A is a positive integer.
// A has exactly 5 digits and no more no less.

// Program functions as follows: 
// Extract the individual digits from number A and store them in R2-R6 registers in that order.
// Result of 1 is stored in R1 if the number A is a Palindrome else result of 0 is stored in R1

// Put your code below this line

@infin
M=0

@0
D=M

@1
M=0

@6
M=D

@buffer
M=D

@first_digit
0;JMP

(first_digit)

@6
M=D

@6
D=M

@8
D=D-M

@first_digit
D;JGE

@6
D=M

@buffer
M=M-D

@5
M=0

@new_num1
0;JMP

(new_num1)

@8
D=M

@buffer
M=M-D

@buffer
D=M

@cont
D;JLT

@5
M=M+1

@new_num1
0;JMP

(cont)

@5
D=M

@buffer
M=D

@second_digit
0;JMP

(second_digit)

@5
M=D

@5
D=M

@8
D=D-M

@second_digit
D;JGE

@5
D=M

@buffer
M=M-D

@4
M=0

@new_num2
0;JMP

(new_num2)

@8
D=M

@buffer
M=M-D

@buffer
D=M

@cont2
D;JLT

@4
M=M+1

@new_num2
0;JMP

(cont2)

@4
D=M

@buffer
M=D

@third_digit
0;JMP

(third_digit)

@4
M=D

@4
D=M

@8
D=D-M

@third_digit
D;JGE

@4
D=M

@buffer
M=M-D

@3
M=0

@new_num3
0;JMP

(new_num3)

@8
D=M

@buffer
M=M-D

@buffer
D=M

@cont3
D;JLT

@3
M=M+1

@new_num3
0;JMP

(cont3)

@3
D=M

@buffer
M=D

@fourth_digit
0;JMP

(fourth_digit)

@3
M=D

@3
D=M

@8
D=D-M

@fourth_digit
D;JGE

@3
D=M

@buffer
M=M-D

@2
M=0

@new_num4
0;JMP

(new_num4)

@8
D=M

@buffer
M=M-D

@buffer
D=M

@cont4
D;JLT

@2
M=M+1

@new_num4
0;JMP

(cont4)

@2
D=M

@comparison1
M=D

@6
D=M

@comparison1
M=M&D

@comparison1
D=M

@END
D;JEQ

@3
D=M

@comparison2
M=D

@5
D=M

@comparison2
M=M&D

@comparison2
D=M

@END
D;JEQ

@1
M=1

(END)

@infin
D=M

@END
D;JEQ