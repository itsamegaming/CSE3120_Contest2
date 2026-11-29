
.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword
INCLUDE GraphWin.inc
.data
className   BYTE "ASMWin",0
MainWin WNDCLASS <NULL,main,NULL,NULL,NULL,NULL,NULL, \
	COLOR_WINDOW,NULL,className>
msg	      MSGStruct <>
winRect   RECT <>
hMainWnd  DWORD ?
hInstance DWORD ?
.code 
main proc
INVOKE GetModuleHandle, NULL
mov hInstance, eax
mov MainWin.hInstance, eax

INVOKE LoadIcon, NULL, IDI_APPLICATION
mov MainWin.hIcon, eax
INVOKE LoadCursor, NULL, IDC_ARROW
mov MainWin.hCursor, eax

Exit_Program:
INVOKE ExitProcess,0
main endp
end main