

BITS 16
GLOBAL amain
amain:


jmp real_entry


column:
db 0

row:
db 0

display16:

push ax
push dx

mov dl, byte [ds:bp+column-begin]
mov dh, byte [ds:bp+row-begin]


mov ax,0xb800
mov es,ax

mov al,dh
mov ah,160
imul ah


push dx
and dx,0x00ff
shl dx,1
add ax, dx
pop dx

xchg si,ax


mov byte [es:si], cl
mov byte [es:si+1], 15


xchg si,ax


inc dl
cmp dl, 80
jae nextrow
jmp display16_done

nextrow:
mov dl,0
inc dh

cmp dh,25
jb display16_done

mov dh,0


display16_done:
mov byte [ds:bp+column-begin], dl
mov byte [ds:bp+row-begin], dh
pop dx
pop ax
ret


sendstring16:

mov cl,[si]
call send16

inc si
cmp byte [si],'$'
jne sendstring16
ret


send16:


push ax
push dx

waitforready:
%ifdef SERIALPORT
%if SERIALPORT != 0
mov dx,SERIALPORT+5
in al,dx
and al,0x20
cmp al,0x20
jne waitforready

mov dx,SERIALPORT
mov al,cl
out dx,al
%endif
%endif


pop dx
pop ax
ret

inttostr16:


push ax
push bx
push cx
push di


mov si,di
add si,cx
dec si
mov byte [si],'$'
dec si


inttostr16_worker:
cmp si,di
jb inttostr16_end

xor dx,dx
mov bx,10
div bx

add dl,030h
mov [si],dl
dec si

cmp ax,0
jne inttostr16_worker

mov cx,si
inc cx

inttostr16_fillspace:
cmp si,di
jb inttostr16_end
mov byte [si],0x20
dec si

jmp inttostr16_fillspace


inttostr16_end:
mov si,cx

pop di
pop cx
pop bx
pop ax

ret


inttohex16:


push ax
push bx
push cx
push di


mov si,di
add si,cx
dec si
mov byte [si],'$'
dec si


inttohex16_worker:
cmp si,di
jb inttohex16_end

xor dx,dx
mov bx,16
div bx

cmp dl,09h
ja alpha
add dl,'0'
jmp writehex

alpha:
sub dl,0ah
add dl,'a'


writehex:
mov [si],dl
dec si

cmp ax,0
jne inttohex16_worker

mov cx,si
inc cx

inttohex16_fillspace:
cmp si,di
jb inttohex16_end
mov byte [si],0x20
dec si

jmp inttohex16_fillspace


inttohex16_end:
mov si,cx

pop di
pop cx
pop bx
pop ax

ret

generatestring16:


str88: db '88=$'
stre801: db 'e801:$'
stre820: db 'e820:',13,10,'$'
strax: db 'ax=$'
strbx: db 'bx=$'
strcx: db 'cx=$'
strdx: db 'dx=$'
strsmaperror: db 'SMAP ERROR!',13,10,'$'
tempbuf: db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

newline: db 13,10,'$'

GLOBAL reservedmem_listcount
reservedmem_listcount: dd 0

GLOBAL readerror
readerror: dd 0

global sectorsread
sectorsread: dd 0

global a20state
a20state: dd 0

global bootdisk
bootdisk: dd 0

global SectorsPerTrack
SectorsPerTrack:	dd 0

global NumberOfHeads
NumberOfHeads:		dd 0

global NumberOfCylinders
NumberOfCylinders: 	dd 0

vesa_info_success:
  db "get VESA info success",13,10,"$"

vesa_info_fail:
  db "get VESA info failed",13,10,"$"

str_failed_getting_data:
  db "   Failure"

str_videomode:
  db "videomode 0x$"


checka20:
  push ds
  push es

  xor ax,ax
  mov ds,ax
  dec ax
  mov es,ax

  mov ax,[es:10h]
  not ax
  push word [0]
  mov [0],ax
  mov ax,[0]
  cmp ax,[es:10h]
  pop word [0]

  pop es
  pop ds
  je checka20_noa20

  mov ax,1
  ret

checka20_noa20:
  mov ax,0
  ret


retry: db 'retry reading disk',13

waitforkeypress:
%ifdef SERIALPORT
%if SERIALPORT != 0
mov dx,SERIALPORT+5
waitforkeypress2:
in al,dx
and al,1
cmp al,1
jne waitforkeypress2
mov dx,SERIALPORT
in al,dx
%endif
%endif
ret


real_entry:


mov ax,0x8000
cli
mov ss,ax
mov sp,0xfff0
sti

xor ebp,ebp
xor esi,esi
mov ax,cs
mov ds,ax
mov es,ax

start:
call begin
begin:
pop bp


lea di,[ds:bp+reservedmem_listcount-begin]
cmp byte [ds:di],0
jne gdtsetup

mov [ds:bp+bootdisk-begin],dl

cmp byte [bp+reservedmem_listcount-begin],0
jne gdtsetup

%ifdef SERIALPORT
%if SERIALPORT !=0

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
%endif
%endif

serialsetupdone:


mov ax,0x6000
mov es,ax
xor di,di

mov ax,0x0800
mov dl,[ds:bp+bootdisk-begin]
int 13h

inc dh
mov [ds:bp+NumberOfHeads-begin],dh
mov ax,cx
and ax,3fh
inc ax
mov [ds:bp+SectorsPerTrack-begin],ax
mov al,ch
shr ch,6
mov ah,ch
mov [ds:bp+NumberOfCylinders-begin],ax


mov ax,08000h
mov es,ax
mov di,0
mov ebx,0

enummem:


xor eax,eax
mov eax,0e820h
mov ecx,20
mov edx,0534D4150h
clc
int 15h

jc endofenummem
cmp eax,0534D4150h
jne endofenummem

cmp ecx,20
jne endofenummem

push di
lea di,[ds:bp+reservedmem_listcount-begin]
inc dword [ds:di]
pop di
add di,20

cmp ebx,0
jne enummem

endofenummem:


lea di,[ds:bp+reservedmem_listcount-begin]
mov ax,word [di]

lea di,[ds:bp+tempbuf-begin]
mov cx,16
call inttohex16


lea si,[ds:bp+strnormal-begin]
call sendstring16


mov cl,';'
call send16


gdtsetup:


in al,92h
test al,02h
jne hasa20

or al,02h
out 92h,al


noa20:
hasa20:

call checka20
lea di,[bp+a20state-begin]
mov [di],ax


mov ax,0x4000
mov es,ax

mov word [es:0],0x6f
mov dword [es:2],0x50000


mov ax,0x5000
mov es,ax
mov dword [es:0],0
mov dword [es:4],0
mov dword [es:8],0x0000ffff
mov dword [es:12],0x00cf9200
mov dword [es:16],0x0000ffff
mov dword [es:20],0x00cf9600


mov dword [es:24],0x0000ffff
mov dword [es:28],0x00cf9b00


mov dword [es:32],0x0000ffff
mov dword [es:36],0x00009a00

mov dword [es:40],0x0000ffff
mov dword [es:44],0x00009200

mov dword [es:48],0x0000ffff
mov dword [es:52],0x00009a03

mov dword [es:56],0
mov dword [es:60],0

mov dword [es:64],0
mov dword [es:68],0

mov dword [es:72],0
mov dword [es:76],0


mov dword [es:80], 0x0000ffff
mov dword [es:84], 0x00AF9B00
mov dword [es:88],0
mov dword [es:92],0


mov dword [es:96], 0
mov dword [es:100],0
mov dword [es:104],0
mov dword [es:108],0


mov ax,0x4000
mov fs,ax
db 0x66
LGDT [fs:0]


mov ax,0xffff
mov ds,ax


cli

mov ebx,cr0
or ebx,1
mov cr0,ebx

jmp short shortjump
shortjump:

nop
nop
mov bx,cs

bits 32
db 0x66
jmp 24:entry32


bits 32


jmp short entry32

extern _vmloader_main

strnormal:
db 'normal boot',13,10,'$'

strcalledlgdt:
db 'Called LGDT (not)',13,10,'$'

sendstring32:

mov cl,[esi]
call sendchar32

inc esi
cmp byte [esi],0
jne sendstring32
ret


sendchar32:
%ifdef SERIALPORT
%if SERIALPORT != 0
mov edx,SERIALPORT+5
in al,dx
and al,0x20
cmp al,0x20
jne sendchar32


mov edx,SERIALPORT
mov al,cl
out dx,al
%endif
%endif
ret


entry32:

shl ebx,16
mov bx,ds

mov cx,es
shl ecx,16
mov cx,fs


mov ax,8
mov ds,ax
mov es,ax
mov fs,ax
mov gs,ax
mov ss,ax

mov esp,0x0002fffc


xor eax,eax
mov edi,esp
and edi,0xffff0000
mov ecx,0xffff
rep stosb


call _vmloader_main


mov al,1
lp:
mov byte [0x0b8000],'l'
mov byte [0x0b8001],al
inc al
mov byte [0x0b8002],'o'
mov byte [0x0b8003],al
inc al
mov byte [0x0b8004],'s'
mov byte [0x0b8005],al
inc al
mov byte [0x0b8006],'e'
mov byte [0x0b8007],al
inc al
mov byte [0x0b8008],'r'
mov byte [0x0b8009],al
inc al


jmp lp

strInsideVMM: db 'Inside gotoVMM',13,10,0
strSetGDT: db 'Have set the GDT',13,10,0


global PageMapLevel4
PageMapLevel4: dd 0

global vmmPA
vmmPA: dd 0

global GDTVA
GDTVA: dd 0

global gotoVMM
gotoVMM:


mov ebx,[vmmPA]

mov esi,strInsideVMM
call sendstring32


mov eax,[PageMapLevel4]
mov cr3,eax


mov word [0x40000],0x6f
mov eax,[GDTVA]
mov dword [0x40002],eax
lgdt [0x40000]

mov esi,strSetGDT
call sendstring32


mov dl,[bootdisk]


mov eax,0x30
mov cr4,eax


mov ecx,0xc0000080
rdmsr
or eax,0x100
wrmsr

mov eax,cr0
or eax,0x80000020
mov cr0,eax
xor eax,eax


jmp 80:0x00400000

global halt


halt:
hlt
jmp halt

global readsectorasm


readsectorasm:

mov dword [0x00078000],eax
mov dword [0x00078004],ebx
mov dword [0x00078008],ecx
mov dword [0x0007800c],edx
mov dword [0x00078010],esi
mov dword [0x00078014],edi
mov dword [0x00078018],ebp
mov dword [0x0007801c],esp


mov eax,readsector16protected
and eax,0xffff
mov dword [0x00078020],eax
mov dword [0x00078024],48


nop
nop
nop
jmp far dword [0x00078020]

readsector16protected:


bits 16
mov ax,40
mov ds,ax
mov es,ax
mov fs,ax
mov gs,ax
mov ss,ax


xor eax,eax
mov cr0,eax

mov ax,0x6000
mov ds,ax
mov eax,readsector16
mov word [0],ax
mov word [2],0x3000
jmp far word [0]

readsector16:


mov ax,0x7000
mov ds,ax
mov ax,0x6000
mov es,ax

mov ss,ax
mov sp,0xfffe

sti


mov ax,0x0201
xor bx,bx


mov cl,[0]
mov dh,[1]
mov ch,[2]
mov dl,[3]

int 0x13

jc readsector_error
mov eax,1
jmp readsector_afterread

readsector_error:
xor eax,eax


readsector_afterread:
mov bx,0x7000
mov ds,bx
mov dword [0x8000],eax


cli

mov ebx,cr0
or ebx,1
mov cr0,ebx

jmp short readsector_sj
readsector_sj:

nop
nop

bits 32
db 0x66
jmp 24:readsector_return

readsector_return:
mov ax,8
mov ds,ax
mov es,ax
mov fs,ax
mov gs,ax
mov ss,ax

mov eax,dword [0x00078000]
mov ebx,dword [0x00078004]
mov ecx,dword [0x00078008]
mov edx,dword [0x0007800c]
mov esi,dword [0x00078010]
mov edi,dword [0x00078014]
mov ebp,dword [0x00078018]
mov esp,dword [0x0007801c]

ret
