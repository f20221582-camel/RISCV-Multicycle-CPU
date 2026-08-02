      addi x5, x0, 0
      addi x6, x0, 1
      addi x7, x0, 6
loop:
      beq  x7, x0, finish
      add  x8, x5, x6
      addi x5, x6, 0
      addi x6, x8, 0
      addi x7, x7, -1
      jal  x0, loop
finish:
      jal  x0, finish