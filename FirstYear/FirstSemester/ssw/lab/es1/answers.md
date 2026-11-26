# Answers

Run the program tutorial with gdb and answer the following questions
only by using gdb interface/commands (no other tools allowed):

1. What is the address (in the form register ± offset) of the variable n given as argument to the function
   fun()?

$ebp+0x8 => 0x0000000a

2. How many bytes are saved in the stack for the local variables of function fun()?

You can see that when we enter the fun functions

```
0x80491b5 <fun+0004>       sub    esp, 0x24
0x80491b8 <fun+0007>       call   0x80490c0 <__x86.get_pc_thunk.bx>
```

we can see that the esp pointers gets subbed by 24 bytes

24 bytes

3. What are the adresses (in the form register ± offset) of val and my_lucky?

val -> $ebp-0xc
my_lucky -> $ebp-0x10

4. What is the address of the third letter in the string name[11]?

0x4080054f

```
$2 = "nipaolo\000\241\004\b"
(qemu) gef➤  p &name
$3 = (char (*)[11]) 0x4080054d
(qemu) gef➤  x 0x4080054d
0x4080054d:     0x6170696e
(qemu) gef➤  x /s0x4080054d
0x4080054d:     "nipaolo"
(qemu) gef➤  x /s0x4080054d+2
0x4080054f:     "paolo"
```

5. What are the addresses (in the form register ± offset) where the two static strings «Insert your
   name: » and «You won!\n» have been saved?

$ebp-0x1353 => "insert your name"
$eax-0x135c => "your name"

6. How many bytes are there between the address of name[11] and the old base pointer saved on the
   stack?

since ????

7. What happens to the stack and the program execution if you insert a
   string longer than 26 characters? Can you explain why?

inserting 26 characters overwrites the number of bytes on the compare and the it evaluates
correctly the comparison

8. Can you execute somehow the function secret_fun()?

Using BufferOverflow
