BITS 64


extern loadedOS
extern textmemory


global getcpunr
getcpunr:
mov eax, dword [fs:0x14]
ret


global getcpuinfo
getcpuinfo:
mov rax, qword [fs:0]
ret


global clearScreen
%if DISPLAYDEBUG == 1
extern linessincelastkey
%endif

clearScreen:
cmp qword [loadedOS],0
jne clearScreenExit
mov rdi,[textmemory]
mov rax,0x0f200f200f200f20
mov rcx,2*80*25 / 8
rep stosq

%if DISPLAYDEBUG == 1
mov byte [linessincelastkey],0
%endif
clearScreenExit:
ret


global getRSP
getRSP:
mov rax,rsp
add rax,8
ret


global getRBP
getRBP:
mov rax,rbp
ret


global _cpuid
_cpuid:
push rax
push rbx
push rcx
push rdx
push r8
push r9


mov r8,rdx
mov r9,rcx

mov rax,[rdi]
mov rbx,[rsi]
mov rcx,[r8]
mov rdx,[r9]

cpuid

mov [rdi],rax
mov [rsi],rbx
mov [r8],rcx
mov [r9],rdx

pop r9
pop r8
pop rdx
pop rcx
pop rbx
pop rax
ret

mrewlock:


global lockedQwordIncrement
lockedQwordIncrement:
lock add qword [rdi],rsi
ret


getTSC:
push rdx
rdtsc
shl rax,32
shr rax,32

shl rdx,32
or rax,rdx
pop rdx
ret

%ifdef SERIALPORT
%if SERIALPORT != 0
extern spinlocktimeout
%endif
%endif


global spinlock
spinlock:
%ifdef SERIALPORT
%if SERIALPORT != 0
sub rsp,8
call getTSC
mov [rsp],rax
%endif
%endif

spinlock_afterinit:

lock bts dword [rdi],0
jc spinlock_wait

xor rax,rax
%ifdef SERIALPORT
%if SERIALPORT != 0
add rsp,8
%endif
%endif
ret

spinlock_wait:
%ifdef SERIALPORT
%if SERIALPORT != 0
cmp qword [spinlocktimeout],0
je spinlock_aftertimeoutcheck


call getTSC
sub rax,[rsp]
cmp rax,[spinlocktimeout]
ja spinlock_timeout

spinlock_aftertimeoutcheck:
%endif
%endif

pause
cmp dword [rdi],0
je spinlock_afterinit
jmp spinlock_wait

%ifdef SERIALPORT
%if SERIALPORT != 0
spinlock_timeout:
mov rax,1
add rsp,8
ret
%endif
%endif


global _enableserial
_enableserial:
%ifdef SERIALPORT
%if SERIALPORT != 0
push rdx
pushfq
mov dx,SERIALPORT+1
mov al,0h
out dx,al

mov dx,SERIALPORT+3
mov al,80h
out dx ,al

mov dx,SERIALPORT
mov al,1h
out dx,al

mov dx,SERIALPORT+1
mov al,0h
out dx,al

mov dx,SERIALPORT+3
mov al,3h
out dx,al
popfq
pop rdx
%endif
%endif
ret


global debugbreak
debugbreak:
db 0xcc
ret

global popcnt_support
popcnt_support:
popcnt rax,rdi
ret


global setjmp
setjmp:

mov rax,[rsp]
mov [rdi+0x00],rax
mov [rdi+0x08],rbp
mov [rdi+0x10],rbx
mov [rdi+0x18],r12
mov [rdi+0x20],r13
mov [rdi+0x28],r14
mov [rdi+0x30],r15
pushfq
pop rax
mov [rdi+0x38],rax
mov [rdi+0x40],rsp
xor rax,rax
setjmpreturn:

mov rsi,[rdi+0x00]
mov [rsp],rsi

mov rbp,[rdi+0x08]
mov rbx,[rdi+0x10]
mov r12,[rdi+0x18]
mov r13,[rdi+0x20]
mov r14,[rdi+0x28]
mov r15,[rdi+0x30]
push qword [rdi+0x38]
popfq

ret

global call32bita
call32bita:


mov qword [rsi],rsp
sub rsi,8
mov rsp,rsi
mov eax,edi

jmp far [call32bit_32bitcodeaddress]

call32bit_32bitcodeaddress:
dd call32bit_32bitcode
dw 88

BITS 32
call32bit_32bitcode:
nop
mov dx,0x8
mov ss,dx
mov es,dx
mov ds,dx
mov esp,esi
nop
nop
push eax
pop ebx
nop
call eax
nop
nop
jmp 80:call32bit_64bitcode

BITS 64
call32bit_64bitcode:
nop
nop
mov dx,0
mov ds,dx
mov es,dx
mov ss,dx
mov ss,dx

add rsp,8
mov rdx,[rsp]
mov rsp,rdx


ret


global longjmp
longjmp:


sub rsp,5*8

mov rax,setjmpreturn
mov [rsp+0x00],rax
mov qword [rsp+0x08],0x50
mov qword [rsp+0x10],2
mov rax,[rdi+0x40]
mov [rsp+0x18],rax
mov qword [rsp+0x20],8
mov rax,rsi
iretq
