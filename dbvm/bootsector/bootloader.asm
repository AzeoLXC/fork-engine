

BITS 16
GLOBAL main

main:
jmp short loader
nop

OEMName:        db 'CETC2.1'
dw 0
dw 0
bootdrive:        db 0
bootdrive2:     db 0
userdefinedbootdrive: db 0
runwithoutmenu:   db 0


db 0
dw 0x00
db 0
dw 0x0000
SPT: dw 62
NOH: dw 65


SectorsPerTrack:  dw 0
NumberOfHeads:    dw 0
NumberOfCylinders:  dw 0
currenttracksector: dw 0x2
currenthead:    dw 0


loader:

wbinvd

mov [cs:0x7000],eax
mov ax,ds
mov [cs:0x7024],ax
xor ax,ax
mov ds,ax

mov [0x7004],ebx
mov [0x7008],ecx
mov [0x700c],edx
mov [0x7010],esi
mov [0x7014],edi
mov [0x7018],ebp
mov [0x701c],esp

mov ax,ss
mov [0x7022],ax
mov ax,es
mov [0x7026],ax
mov ax,fs
mov [0x7028],ax
mov ax,gs
mov [0x702a],ax

pushf
pop ax
mov [0x702c],ax

cli

sgdt [0x7030]


mov eax,cr0
mov [start_CR0],eax


mov ax,0xb800
mov gs,ax


mov ax,3000h
mov es,ax
mov ax,cs
mov ds,ax

mov [bootdrive],dl


xor ax,ax
mov ss,ax
mov sp,0x3ff0

call zeroUsableMemory
call clearscreen

mov si,msg
call writeline


sti

push es
push ds


mov ax,0
int 13h


push es
mov ax,0x6000
mov es,ax
mov di,0
mov ax,0800h
int 13h
pop es


inc dh
mov [NumberOfHeads],dh
mov ax,cx
and ax,3fh
inc ax
mov [SectorsPerTrack],ax
mov al,ch
shr ch,6
mov ah,ch
mov [NumberOfCylinders],ah


mov cx,(size/512)+1
mov bx,0x0000


push cx


reader:
mov ax,0x0201
mov cx,[currenttracksector]
mov dh,[currenthead]
mov dl,[bootdrive]

clc
int 13h
sti
jnc reader_ok

reader_err:
mov ah,0
mov dl,[bootdrive]
int 13h
jmp reader

reader_ok:


add bx,512
cmp bx,0
jne checksector


mov bx,es
add bx,0x1000
mov es,bx
xor bx,bx

checksector:

mov dx,[currenttracksector]
inc dl
mov [currenttracksector],dx

push bx
mov bl,'.'
call writechar
pop bx

cmp dl,[SectorsPerTrack]
jb adjusted_currentsector

mov dl,1
mov [currenttracksector],dx


inc byte [currenthead]
mov dl,[currenthead]
cmp dl,[NumberOfHeads]
jne adjusted_head

mov byte [currenthead],0


inc dh
mov [currenthead],dx

adjusted_head:

adjusted_currentsector:

pop cx
dec cx
cmp cx,0
push cx
jne reader


pop cx

pop ds
pop es

done:

mov dl,[bootdrive]

mov dword [0x7c00],0

inc byte [currentline]


jmp 3000h:0000h


currentline: db 0
currentcolumn: dw 0


writechar:
push ax
mov al,80
mul byte [currentline]
add ax,[currentcolumn]
shl ax,1

xchg ax,di


mov byte [gs:di],bl
mov byte [gs:di+1],12

xchg ax,di

pop ax
inc word [currentcolumn]


ret


writeline:
mov ah,160
mov al,[currentline]
mul ah
mov di,ax

writeline_loop:
cmp byte [si],0
je writeline_done

mov al,[si]
mov [gs:di],al
mov byte [gs:di+1],15

add di,2
inc si
jmp writeline_loop

writeline_done:
inc byte [currentline]
ret

clearscreen:
push es
push gs
pop es
push cx
mov cx,2*80*25 / 4
rep stosd
pop cx
pop es
ret


zeroUsableMemory:
push es
pusha
xor ax,ax
int 0x12
test ax,ax
je zeroUsabeMemory_error

cmp ax,0x86
je zeroUsabeMemory_error

cmp ax,0x80
je zeroUsabeMemory_error

jmp zeroUsabeMemory_start
zeroUsabeMemory_error:
mov ax,600

zeroUsabeMemory_start:
sub ax,64
xchg bx,ax
xor eax,eax
mov si,0x1000

zeroUsableMemory_clear:
mov es,si
mov cx,(0x1000/4)
xor di,di
rep stosd
add si,0x1000
sub bx,64


jnb zeroUsableMemory_clear
popa
pop es
ret


msg:
db 'DBVM BS',0


times 506-($-$$) db 0

start_CR0:
        dd 0

BootSignature:
        dw 0aa55h
