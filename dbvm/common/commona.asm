bits 32


global getESP
getESP:
mov eax,esp
add eax,4
ret


global inportb
inportb:
push ebp
mov ebp,esp

mov edx,[ebp+8]
in al,dx

pop ebp
ret


global _cpuid
_cpuid:
push ebp
mov ebp,esp

push eax
push ebx
push ecx
push edx

mov eax,[ebp+8]
mov eax,[eax]
mov ebx,[ebp+12]
mov ebx,[ebx]
mov ecx,[ebp+16]
mov ecx,[ecx]
mov edx,[ebp+20]
mov edx,[edx]
cpuid

push ebx
mov ebx,eax
mov eax,[ebp+8]
mov [eax],ebx
pop ebx

mov eax,[ebp+12]
mov [eax],ebx

mov eax,[ebp+16]
mov [eax],ecx

mov eax,[ebp+20]
mov [eax],edx

pop edx
pop ecx
pop ebx
pop eax

mov esp,ebp
pop ebp
ret


global spinlock
spinlock:
push ebp
mov ebp,esp

push ebx
mov ebx,[ebp+8]

spinlock_loop:

pushad
xor eax,eax
cpuid
popad


cmp dword [ebx],0
je spinlock_getlock
pause
jmp spinlock_loop

spinlock_getlock:
mov eax,1
xchg eax,[ebx]
cmp eax,0
jne spinlock_loop

pop ebx

pop ebp
ret


global outportb
outportb:
push ebp
mov ebp,esp
mov edx,[ebp+8]
mov eax,[ebp+12]

out dx,al

pop ebp
ret


global showstate
extern showstatec
showstate:

pushad
pushfd
mov eax,cr0
push eax

mov eax,0
push eax
mov eax,cr2
push eax
mov eax,cr3
push eax

sub esp,8
sgdt [esp]
mov eax,[esp+2]
add esp,8
push eax

sub esp,8
sidt [esp]
mov eax,[esp+2]
add esp,8
push eax

push esp
call showstatec
add esp,4+32+4+4+4+4+4+4+4
ret
