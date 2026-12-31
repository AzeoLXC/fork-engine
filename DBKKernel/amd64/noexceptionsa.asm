_TEXT SEGMENT 'CODE'

PUBLIC NoException14
NoException14:


add rsp,8
push rax
mov rax,ExceptionlessCopy_Exception
mov [rsp+8],rax
pop rax
iretq


PUBLIC ExceptionlessCopy_Internal


ExceptionlessCopy_Internal:
push rbp
mov rbp,rsp


mov [rbp+10h],rsi
mov [rbp+18h],rdi

mov rsi,rdx
mov rdi,rcx
mov rcx,r8

rep movsb


ExceptionlessCopy_Exception:
mov rsi,[rbp+10h]
mov rdi,[rbp+18h]
sub r8,rcx
mov rax,r8

pop rbp
ret


_TEXT   ENDS
        END