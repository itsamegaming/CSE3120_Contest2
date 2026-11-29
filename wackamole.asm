
.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword
INCLUDE GraphWin.inc

.data
WindowName  BYTE "ASM Windows App",0
className   BYTE "ASMWin",0
MainWin WNDCLASS <NULL,WinProc,NULL,NULL,NULL,NULL,NULL, \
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
INVOKE RegisterClass, ADDR MainWin
.IF eax == 0
jmp Exit_Program
.ENDIF
INVOKE CreateWindowEx, 0, ADDR className,
	  ADDR WindowName,MAIN_WINDOW_STYLE,
	  CW_USEDEFAULT,CW_USEDEFAULT,CW_USEDEFAULT,
	  CW_USEDEFAULT,NULL,NULL,hInstance,NULL
mov hMainWnd,eax
INVOKE ShowWindow, hMainWnd, SW_SHOW
INVOKE UpdateWindow, hMainWnd
Message_Loop:
	INVOKE GetMessage, ADDR msg, NULL,NULL,NULL
	.IF eax == 0
	  jmp Exit_Program
	.ENDIF
	INVOKE DispatchMessage, ADDR msg
    jmp Message_Loop
Exit_Program:
INVOKE ExitProcess,0
main endp
WinProc PROC hWnd:DWORD, uMsg:DWORD, wParam:DWORD, lParam:DWORD
    .IF uMsg == WM_CLOSE
        INVOKE PostQuitMessage, 0
        xor eax, eax
    .ELSE
        INVOKE DefWindowProc, hWnd, uMsg, wParam, lParam
    .ENDIF
    ret
WinProc ENDP
end main