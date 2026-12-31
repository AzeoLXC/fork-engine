_TEXT SEGMENT 'CODE'

PUBLIC _NoException14
_NoException14:
		add esp,4


		push eax
		mov eax, ExceptionlessCopy_Exception
		mov dword ptr [esp+4],eax
		pop eax
		iretd


PUBLIC _ExceptionlessCopy_Internal
_ExceptionlessCopy_Internal:
		push ebp
		mov ebp, esp


		push ecx
		push edi
		push esi

		mov esi, [ebp+0ch]
		mov edi, [ebp+08h]
		mov ecx, [ebp+10h]

		rep movsb

	ExceptionlessCopy_Exception:
		sub [ebp+10h],ecx
		mov eax, [ebp + 10h]
		pop esi
		pop edi
		pop ecx
		pop ebp
		ret

_TEXT   ENDS

        END

