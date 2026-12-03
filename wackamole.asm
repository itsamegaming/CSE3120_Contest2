
.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword
INCLUDE Irvine32.inc
INCLUDE GraphWin.inc
;links the Windows GUI, GDI drawing, transparent bitmap, audio, COM and multimedia libraries
INCLUDELIB User32.lib
INCLUDELIB Gdi32.lib
INCLUDELIB Msimg32.lib
INCLUDELIB Xaudio2.lib
INCLUDELIB Ole32.lib
INCLUDELIB Winmm.lib
;loads a bitmap, icon or cursor. Returns its handle in eax
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-loadimagea
LoadImageA PROTO :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD
;sends a message directly to a window. Used to change the silaghi bitmap
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-sendmessagea
SendMessageA PROTO :DWORD, :DWORD, :DWORD, :DWORD
;gets the drawable window size. right is the width and bottom is the height
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-getclientrect
GetClientRect PROTO :DWORD, :PTR RECT
;creates a font with the size and name passed in. Returns the font handle
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-createfonta
CreateFontA PROTO :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD,:DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD
;changes the text of a window or text control
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-setwindowtexta
SetWindowTextA PROTO :DWORD, :PTR BYTE
;starts a timer or resets an existing one. Sends WM_TIMER when the interval passes
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-settimer
SetTimer PROTO :DWORD, :DWORD, :DWORD, :DWORD
;stops the timer with the matching window and timer id
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-killtimer
KillTimer PROTO :DWORD, :DWORD
;changes the mouse pointer to the cursor handle passed in
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-setcursor
SetCursor PROTO STDCALL :DWORD
;changes window position, size or stacking order. Also used to refresh the window frame
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-setwindowpos
SetWindowPos PROTO :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD
;starts drawing for WM_PAINT and fills the paint structure with the drawing DC
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-beginpaint
BeginPaint         PROTO :DWORD, :DWORD
;finishes drawing and releases the DC obtained by BeginPaint
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-endpaint
EndPaint           PROTO :DWORD, :DWORD
;creates a memory DC so a bitmap can be selected into it and drawn from
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-createcompatibledc
CreateCompatibleDC PROTO :DWORD
;selects a bitmap or font into a DC. Returns the old object so it can be restored
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-selectobject
SelectObject       PROTO :DWORD, :DWORD
;deletes a memory DC after it is finished being used
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-deletedc
DeleteDC           PROTO :DWORD
;copies part of a bitmap to another DC without resizing it
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-bitblt
BitBlt             PROTO :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD
;sets how text backgrounds are drawn. TRANSPARENT keeps the background behind the text
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-setbkmode
SetBkMode          PROTO :DWORD, :DWORD
;draws text inside a RECT using the alignment flags passed in
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-drawtexta
DrawTextA          PROTO :DWORD, :DWORD, :DWORD, :DWORD, :DWORD
;marks a rectangle or the whole window to be redrawn by WM_PAINT
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-invalidaterect
InvalidateRect     PROTO :DWORD, :DWORD, :DWORD
;loads a font file. FR_PRIVATE makes it available to this program
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-addfontresourceexa
AddFontResourceExA PROTO :DWORD, :DWORD, :DWORD
;draws and resizes a bitmap while skipping pixels matching the transparent color
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-transparentblt
TransparentBlt PROTO :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD
;copies a bitmap to another DC and stretches it to the destination size
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-stretchblt
StretchBlt PROTO :DWORD, :DWORD, :DWORD, :DWORD, :DWORD,:DWORD, :DWORD, :DWORD, :DWORD, :DWORD, :DWORD
;deletes a bitmap or font when it is no longer being used
;https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-deleteobject
DeleteObject PROTO :DWORD
;gets a window setting. GWL_STYLE gets the current window style flags
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-getwindowlonga
GetWindowLongA PROTO :DWORD, :DWORD
;changes a window setting. Used to turn resizing off during gameplay
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-setwindowlonga
SetWindowLongA PROTO :DWORD, :DWORD, :DWORD
;destroys a window or child control when it is no longer needed
;https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-destroywindow
DestroyWindow PROTO :DWORD
;sets up COM on this thread using the threading mode passed in
;https://learn.microsoft.com/en-us/windows/win32/api/combaseapi/nf-combaseapi-coinitializeex
CoInitializeEx PROTO :DWORD, :DWORD
;creates the XAudio2 engine and stores its interface pointer
;https://learn.microsoft.com/en-us/windows/win32/api/xaudio2/nf-xaudio2-xaudio2create
XAudio2Create  PROTO :DWORD, :DWORD, :DWORD
;sends a text command to MCI. Used to open, change volume and play the background music
;https://learn.microsoft.com/en-us/previous-versions/dd757161(v=vs.85)
mciSendStringA PROTO :DWORD, :DWORD, :DWORD, :DWORD
LoadWavFile PROTO,pFilename:DWORD,pBuffer:DWORD,bufferCapacity:DWORD
CreateSoundVoices PROTO,pFormat:DWORD, pVoices:DWORD,voiceCount:DWORD, pCreated:DWORD
PlaySoundEffect PROTO,pVoices:DWORD, voiceCount:DWORD,pSamples:DWORD, audioBytes:DWORD
IMAGE_CURSOR EQU 2
RandomPicture PROTO, holeNumber:DWORD
ParseWavSound PROTO,pWav:DWORD, wavBytes:DWORD, pFormat:DWORD, ppSamples:DWORD, pAudioBytes:DWORD
;paint information laid out like the 32 bit Windows PAINTSTRUCT
GamePaint STRUCT
    paintDC     DWORD ?
    eraseFlag   DWORD ?
    paintArea   RECT <>
    restoreFlag DWORD ?
    updateFlag  DWORD ?
    reserved    BYTE 32 DUP(?)
GamePaint ENDS
;scales a design value using the current window scale. Changes eax and edx
ScaleValue MACRO destination, original
    mov eax, original
    mul scaleNum
    div scaleDen
    mov destination, eax
ENDM
;wav format layout matching WAVEFORMATEX. Packing 1 keeps it 18 bytes
HitWaveFormat STRUCT 1
    formatTag       WORD 0
    channels        WORD 0
    samplesPerSec   DWORD 0
    avgBytesPerSec  DWORD 0
    blockAlign      WORD 0
    bitsPerSample   WORD 0
    extraSize       WORD 0
HitWaveFormat ENDS
;audio buffer description passed to SubmitSourceBuffer. The samples themselves are stored separately
HitAudioBuffer STRUCT 4
    audioFlags DWORD 40h
    audioBytes DWORD 0
    pAudioData DWORD 0
    playBegin DWORD 0
    playLength DWORD 0
    loopBegin DWORD 0
    loopLength DWORD 0
    loopCount DWORD 0
    pContext DWORD 0
HitAudioBuffer ENDS
;voice state returned by GetState. buffersQueued is used to find a free voice
HitVoiceState STRUCT 4
    pCurrentContext DWORD 0
    buffersQueued DWORD 0
    samplesPlayed QWORD 0
HitVoiceState ENDS
;assets, handles, flags and game variables
.data
backPressedImage BYTE "assets/backButtonPressed.bmp", 0
hBackPressedImage DWORD 0
backButtonPressed BYTE 0
TIMER_BACK_MENU EQU 31
COINIT_APARTMENTTHREADED EQU 2
hitBuffer HitAudioBuffer <>
hitPlayResult DWORD 0
hitFormat     HitWaveFormat <>
pHitSamples   DWORD 0
hitAudioBytes DWORD 0
hitParseOK    DWORD 0
hitSoundBuffer BYTE 131072 DUP(?)
hitSoundFile   DWORD ?
hitSoundBytes  DWORD 0
COINIT_MULTITHREADED      EQU 0
XAUDIO2_DEFAULT_PROCESSOR EQU 1 
pXAudio2 DWORD 0
audioInitResult DWORD ?
molecenterX DWORD ?
molecenterY DWORD ?
GWL_STYLE       EQU -16
WS_THICKFRAME   EQU 00040000h
WS_MAXIMIZEBOX  EQU 00010000h
WM_SIZE EQU 0005h
SIZE_MINIMIZED EQU 1
savedWindowStyle DWORD ?
scoreRect RECT <600, 30, 780, 80>
scoreDrawFormat BYTE "Score: %u",0
scoreDrawText   BYTE 32 DUP(0)
showScore       DWORD 0
timerRect RECT <600, 90, 900, 140>
timerDrawFormat BYTE "Timer: %u", 0
timerDrawText   BYTE 32 DUP(0)
showTimer       DWORD 0
highScoreRect RECT <600, 90, 900, 140>
highScoreDrawFormat BYTE "High Score: %u", 0
highScoreDrawText   BYTE 32 DUP(0)
showHighScore       DWORD 0
showTitle DWORD 0
titleX DWORD ?
titleY DWORD ?
titleWidth DWORD ?
titleHeight DWORD ?
WM_PAINT EQU 000Fh
backgroundWidth  DWORD 0
backgroundHeight DWORD 0
FR_PRIVATE EQU 0010h
WS_CLIPCHILDREN EQU 02000000h
WS_CLIPSIBLINGS EQU 04000000h
BS_PUSHBUTTON equ 0h
WM_TIMER EQU 0113h
SW_HIDE EQU 0
SW_SHOW EQU 5
WM_COMMAND EQU 0111h       
STN_CLICKED EQU 0
SS_NOTIFY EQU 0100h
WM_SETFONT EQU 0030h
WM_SETCURSOR EQU 0020h
tempPlayButtonText BYTE "PLAY", 0
buttonClass BYTE "Button", 0
htempPlayButton DWORD ?
ID_PLAY EQU 100
;asset filenames. Each one ends in 0 so Windows knows where the name stops
silaghiImage BYTE "assets/2022_Silaghi_R1_L3362_smalls_bmp3.bmp", 0
evilSilaghiImage BYTE "assets/evilSilaghi.bmp", 0
goodSilaghiImage BYTE "assets/goodSilaghi.bmp",0
backgroundImage BYTE "assets/background.bmp",0
gameFont BYTE "assets/Pixelfont-Regular.ttf", 0
titleImage BYTE "assets/title.bmp", 0
playButtonImage BYTE "assets/playButton.bmp", 0
howToPlayButtonImage BYTE "assets/howtoplaybutton.bmp", 0
moleHillImage BYTE "assets/moleHill.bmp", 0
pressedPlayButtonImage BYTE "assets/pressedPlayButton.bmp", 0
hitSoundEffect BYTE "assets/Squeaky_Toy_Sound_Effect.wav", 0
whackSoundFilename BYTE "assets/Whack.wav", 0
howtoPlayButtonPressedImage BYTE "assets/howToPlayPressed.bmp", 0
backImage BYTE "assets/backButton.bmp", 0
showHowToPage DWORD 0
helpImageSize DWORD ?
helpImageY DWORD ?
helpColumnGap DWORD ?
helpNormalX DWORD ?
helpBadX DWORD ?
helpGoodX DWORD ?
helpNormalPoints BYTE "+1", 0
helpBadPoints BYTE "-1", 0
helpGoodPoints BYTE "+10", 0
hBackImage DWORD 0
backX DWORD ?
backY DWORD ?
backWidth DWORD ?
backHeight DWORD ?
hhowtoPlayButtonPressedImage DWORD ?
hHelpNormal DWORD 0
hHelpBad DWORD 0
hHelpGood DWORD 0
helpRect RECT <>
helpOffsetX DWORD 0
helpOffsetY DWORD 0
helpCanvasWidth DWORD ?
helpCanvasHeight DWORD ?
whackSoundBuffer BYTE 131072 DUP(?)
whackSoundBytes DWORD 0
whackFormat HitWaveFormat <>
pwhackSamples DWORD 0
whackAudioBytes DWORD 0
whackParseOK DWORD 0
whackVoices DWORD 4 DUP(0)
whackVoicesCreated DWORD 0
whackVoiceResult DWORD 80004005h
whackPlayResult DWORD 0
hpressedPlayButtonImage DWORD ?
hmoleHillImage DWORD ?
moleHillTitleImageX DWORD ?
moleHillTitleImageY DWORD ?
moleHillImageWidth DWORD ?
moleHillImageHeight DWORD ?
showTitlemoleHillImage BYTE 0
showGamemoleHillImage BYTE 0
playButtonX DWORD ?
playButtonY DWORD ?
playButtonWidth DWORD ?
playButtonHeight DWORD ?
hplayButton DWORD ?
showPlayButton BYTE 0
howtoplayButtonX DWORD ?
howtoplayButtonY DWORD ?
howtoplayButtonWidth DWORD ?
howtoplayButtonHeight DWORD ?
hhowtoplayButton DWORD ?
showhowtoPlayButton BYTE 0
fontName BYTE "Pixelfont", 0
hbackgroundImage DWORD ?
hammer BYTE "assets/hammer_left_face.cur", 0
hhamer DWORD ?
staticClass BYTE "STATIC",0
hBitmap DWORD ?
WindowName  BYTE "Whack A Silaghi",0
className   BYTE "ASMWin",0
MainWin WNDCLASS <NULL,WinProc,NULL,NULL,NULL,NULL,NULL, \
	COLOR_WINDOW,NULL,className>
msg	      MSGStruct <>
winRect   RECT <>
hMainWnd  DWORD ?
hInstance DWORD ?
IMAGE_BITMAP   EQU 0
LR_LOADFROMFILE EQU 0010h
WS_CHILD EQU 40000000h
STM_SETIMAGE EQU 0172h
SS_BITMAP EQU 0Eh
;handles for the nine clickable silaghi controls, numbered left to right and top to bottom
hHole1 DWORD ?
hHole2 DWORD ?
hHole3 DWORD ?
hHole4 DWORD ?
hHole5 DWORD ?
hHole6 DWORD ?
hHole7 DWORD ?
hHole8 DWORD ?
hHole9 DWORD ?
;timer ids 1 through 9 make each hidden target return
TIMER_HOLE1RETURN EQU 1
TIMER_HOLE2RETURN EQU 2
TIMER_HOLE3RETURN EQU 3
TIMER_HOLE4RETURN EQU 4
TIMER_HOLE5RETURN EQU 5
TIMER_HOLE6RETURN EQU 6
TIMER_HOLE7RETURN EQU 7
TIMER_HOLE8RETURN EQU 8
TIMER_HOLE9RETURN EQU 9
;timer ids 11 through 19 hide targets that were not clicked
TIMER_HOLE1LEAVE EQU 11
TIMER_HOLE2LEAVE EQU 12
TIMER_HOLE3LEAVE EQU 13
TIMER_HOLE4LEAVE EQU 14
TIMER_HOLE5LEAVE EQU 15
TIMER_HOLE6LEAVE EQU 16
TIMER_HOLE7LEAVE EQU 17
TIMER_HOLE8LEAVE EQU 18
TIMER_HOLE9LEAVE EQU 19
TIMER_GAME EQU 10
TIMER_HOWTOPLAY_MENU EQU 30
TIMER_GAME_COUNT DWORD 30
playButtonPressed BYTE 0
howToPlayButtonPressed BYTE 0
TIMER_START_GAME EQU 20
hTIMER_GAME_COUNT DWORD ?
TIMER_GAME_MESSAGE BYTE "Time Left: ", 0
hTIMER_GAME_MESSAGE DWORD ?
TIMER_GAME_COUNT_TEXT BYTE 12 DUP(?)
TYPE_NORMAL EQU 0
TYPE_EVIL   EQU 1
TYPE_GOOD   EQU 2
hole1Type DWORD TYPE_NORMAL
hole2Type DWORD TYPE_NORMAL
hole3Type DWORD TYPE_NORMAL
hole4Type DWORD TYPE_NORMAL
hole5Type DWORD TYPE_NORMAL
hole6Type DWORD TYPE_NORMAL
hole7Type DWORD TYPE_NORMAL
hole8Type DWORD TYPE_NORMAL
hole9Type DWORD TYPE_NORMAL
hGoodSilaghi DWORD ?
hBadSilaghi DWORD ?
hNormalSilaghi DWORD ?
hTitleImage DWORD ?
scoreText BYTE 12 DUP(?)
score DWORD 0
scoreFormat BYTE "%u",0
hscore DWORD ?
scoreMessage BYTE "Score: ",0
hScoreMessage DWORD ?
rc RECT <>
winWidth  DWORD ?
winHeight DWORD ?
hFont    DWORD ?
tempGameTitle BYTE "Whack A Silaghi",0
htempGameTitle DWORD ?
highScoreMessage BYTE "High Score: ",0
highScore DWORD 0
highScoreText BYTE 12 DUP(?)
hhighScore DWORD ?
hhighScoreMessage DWORD ?
highScoreX DWORD ?
highScoreY DWORD ?
highScoreWidth DWORD ?
highScoreHeight DWORD ?
scaleNum DWORD ?
scaleDen DWORD ?
scaledFontSize DWORD ?
holeSize   DWORD ?
holeGapX   DWORD ?
holeGapY   DWORD ?
gameRunning DWORD 0
pMasterVoice DWORD 0
masterVoiceResult DWORD ?
HIT_VOICE_COUNT EQU 8
hitVoices DWORD HIT_VOICE_COUNT DUP(0)
hitVoicesCreated DWORD 0
hitVoiceResult DWORD 80004005h
musicOpen BYTE 'open "assets/backgroundmusic.wav" type mpegvideo alias bgm', 0
musicPlay BYTE "play bgm repeat", 0
musicStop BYTE "stop bgm", 0
musicClose BYTE "close bgm", 0
musicVolume BYTE "setaudio bgm volume to 250", 0
musicOpenResult DWORD ?
musicPlayResult DWORD ?
.code 
;sets up audio, loads the assets and creates the main window before starting the message loop
;XAudio2 tutorial for setting up voices and playing sounds (C++ examples, same API used here)
;https://learn.microsoft.com/en-us/windows/win32/xaudio2/how-to--play-a-sound-with-xaudio2
main proc
INVOKE CoInitializeEx, NULL, COINIT_APARTMENTTHREADED
mov audioInitResult, eax
.IF SDWORD PTR audioInitResult >= 0
    INVOKE XAudio2Create, ADDR pXAudio2, 0, XAUDIO2_DEFAULT_PROCESSOR
    mov audioInitResult, eax
.ENDIF
.IF audioInitResult == 0 && pXAudio2 != 0
    mov ecx, pXAudio2
    mov eax, [ecx]
    push 6                      
    push 0                     
    push 0                     
    push 0                      
    push 0                     
    push 0                      
    push OFFSET pMasterVoice
    push ecx
    call DWORD PTR [eax + 28]   
    mov masterVoiceResult, eax
.ENDIF
INVOKE LoadWavFile,ADDR hitSoundEffect,ADDR hitSoundBuffer,SIZEOF hitSoundBuffer
mov hitSoundBytes, eax
.IF hitSoundBytes != 0
    INVOKE ParseWavSound,ADDR hitSoundBuffer,hitSoundBytes,ADDR hitFormat, ADDR pHitSamples,ADDR hitAudioBytes
    mov hitParseOK, eax
.ENDIf
.IF hitParseOK != 0 && pMasterVoice != 0
    INVOKE CreateSoundVoices,ADDR hitFormat,ADDR hitVoices,LENGTHOF hitVoices,ADDR hitVoicesCreated
    mov hitVoiceResult, eax
.ENDIF
INVOKE LoadWavFile,ADDR whackSoundFilename, ADDR whackSoundBuffer,SIZEOF whackSoundBuffer
mov whackSoundBytes, eax
.IF whackSoundBytes != 0
    INVOKE ParseWavSound,ADDR whackSoundBuffer, whackSoundBytes, ADDR whackFormat, ADDR pWhackSamples, ADDR WhackAudioBytes
    mov whackParseOK, eax
.ENDIF
.IF whackParseOK != 0 && pMasterVoice != 0
    INVOKE CreateSoundVoices,ADDR whackFormat,ADDR whackVoices,LENGTHOF whackVoices,ADDR whackVoicesCreated
    mov whackVoiceResult, eax
.ENDIF

call Randomize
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
	  ADDR WindowName,MAIN_WINDOW_STYLE OR WS_CLIPCHILDREN,
	  CW_USEDEFAULT,CW_USEDEFAULT,CW_USEDEFAULT,
	  CW_USEDEFAULT,NULL,NULL,hInstance,NULL
mov hMainWnd,eax
INVOKE LOADImageA, NULL, ADDR hammer, IMAGE_CURSOR, 0,0, LR_LOADFROMFILE
mov hhamer, eax
INVOKE LoadImageA, NULL, ADDR backgroundImage, IMAGE_BITMAP,0, 0, LR_LOADFROMFILE
mov hbackgroundImage, eax
INVOKE LoadImageA, NULL, ADDR titleImage, IMAGE_BITMAP,0, 0, LR_LOADFROMFILE
mov hTitleImage, eax
INVOKE LoadImageA, NULL, ADDR playButtonImage, IMAGE_BITMAP,0, 0, LR_LOADFROMFILE
mov hplayButton, eax
INVOKE LoadImageA, NULL, ADDR howtoplayButtonImage, IMAGE_BITMAP,0, 0, LR_LOADFROMFILE
mov hhowtoplayButton, eax
INVOKE LoadImageA, NULL, ADDR moleHillImage, IMAGE_BITMAP,0, 0, LR_LOADFROMFILE
mov hmoleHillimage, eax
INVOKE LoadImageA, NULL, ADDR pressedPlayButtonImage, IMAGE_BITMAP,0, 0, LR_LOADFROMFILE
mov hpressedPlayButtonImage, eax
INVOKE LoadImageA, NULL, ADDR howtoPlayButtonPressedImage, IMAGE_BITMAP,0, 0, LR_LOADFROMFILE
mov hhowtoPlayButtonPressedImage, eax
INVOKE LoadImageA, NULL, ADDR silaghiImage,IMAGE_BITMAP, 200, 200, LR_LOADFROMFILE
mov hHelpNormal, eax
INVOKE LoadImageA, NULL, ADDR evilSilaghiImage,IMAGE_BITMAP, 200, 200, LR_LOADFROMFILE
mov hHelpBad, eax
INVOKE LoadImageA, NULL, ADDR goodSilaghiImage,IMAGE_BITMAP, 200, 200, LR_LOADFROMFILE
mov hHelpGood, eax
INVOKE LoadImageA, NULL, ADDR backImage,IMAGE_BITMAP, 220, 110, LR_LOADFROMFILE
mov hBackImage, eax
INVOKE LoadImageA, NULL, ADDR backPressedImage, IMAGE_BITMAP, 220, 110, LR_LOADFROMFILE
mov hBackPressedImage, eax
INVOKE AddFontResourceExA, ADDR gameFont, FR_PRIVATE, NULL
INVOKE GetClientRect, hMainWnd, ADDR rc
mov eax, rc.right
imul eax, 1080
mov edx, rc.bottom
imul edx, 1920
.IF eax <= edx
    mov eax, rc.right
    mov scaleNum, eax
    mov scaleDen, 1920
.ELSE
    mov eax, rc.bottom
    mov scaleNum, eax
    mov scaleDen, 1080
.ENDIF
ScaleValue scaledFontSize, 80
.IF scaledFontSize == 0
    mov scaledFontSize, 1
.ENDIF
mov eax, scaledFontSize
neg eax
INVOKE CreateFontA, eax, 0, 0, 0, 400,0, 0, 0, 1, 0, 0, 0, 0, ADDR fontName
mov hFont, eax
INVOKE mciSendStringA, ADDR musicOpen, NULL, 0, NULL
mov musicOpenResult, eax
.IF eax == 0
    INVOKE mciSendStringA, ADDR musicVolume, NULL, 0, NULL
    INVOKE mciSendStringA, ADDR musicPlay, NULL, 0, NULL
    mov musicPlayResult, eax
.ENDIF
Call CreateStartMenu
;gets the next message and keeps running until Windows returns WM_QUIT
Message_Loop:
	INVOKE GetMessage, ADDR msg, NULL,NULL,NULL
	.IF eax == 0
	  jmp Exit_Program
	.ENDIF
    ;MSG message field is at byte offset 4 in this 32 bit layout. Plays a click for parent and child mouse presses
    .IF DWORD PTR msg[4] == WM_LBUTTONDOWN
        INVOKE PlaySoundEffect, ADDR hitVoices,hitVoicesCreated,pHitSamples,hitAudioBytes
mov hitPlayResult, eax
    .ENDIF
	INVOKE DispatchMessage, ADDR msg
    jmp Message_Loop
Exit_Program:
INVOKE ExitProcess,0
main endp
;handles the window messages for drawing, clicks, resizing and timers. Uses ebx so it is saved and restored
WinProc PROC USES ebx hWnd:DWORD, uMsg:DWORD, wParam:DWORD, lParam:DWORD
    LOCAL ps:GamePaint
    LOCAL memoryDC:DWORD
    LOCAL oldBitmap:DWORD
    LOCAL oldFont:DWORD
    ;close requested. Posts WM_QUIT so the main message loop exits
    .IF uMsg == WM_CLOSE
        INVOKE PostQuitMessage, 0
        xor eax, eax
    ;window resized. Recalculates the scale and font for the new client size
    .ELSEIF uMsg == WM_SIZE
        .IF wParam != 1      
            INVOKE GetClientRect, hWnd, ADDR rc
            .IF rc.right != 0 && rc.bottom != 0
                mov eax, rc.right
                imul eax, 1080
                mov edx, rc.bottom
                imul edx, 1920
                .IF eax <= edx
                    mov eax, rc.right
                    mov scaleNum, eax
                    mov scaleDen, 1920
                .ELSE
                    mov eax, rc.bottom
                    mov scaleNum, eax
                    mov scaleDen, 1080
                .ENDIF
                INVOKE InvalidateRect, hWnd, NULL, TRUE
                .IF hFont != 0
                    INVOKE DeleteObject, hFont
                    mov hFont, 0
                .ENDIF
                ScaleValue scaledFontSize, 80
                .IF scaledFontSize == 0
                    mov scaledFontSize, 1
                .ENDIF
                mov eax, scaledFontSize
                neg eax
                INVOKE CreateFontA, eax, 0, 0, 0, 400,0, 0, 0, 1, 0, 0, 0, 0, ADDR fontName
                mov hFont, eax
            .ENDIF
        .ENDIF
    xor eax, eax
    ret
    ;main window mouse press. Checks the drawn menu button rectangles
    .ELSEIF uMsg == WM_LBUTTONDOWN
    ;only checks the back button while the help page is open
    .IF showHowToPage != 0
    movsx eax, WORD PTR lParam
    movsx edx, WORD PTR lParam[2]
    mov ecx, backX
    add ecx, backWidth
    mov ebx, backY
    add ebx, backHeight
    .IF eax >= backX && eax < ecx
        .IF edx >= backY && edx < ebx
            .IF backButtonPressed == 0
            mov backButtonPressed, 1
            INVOKE InvalidateRect, hWnd, NULL, FALSE
            INVOKE SetTimer, hWnd, TIMER_BACK_MENU, 100, NULL
.ENDIF
 ;checks play only when the main menu is showing it
        .ENDIF
    .ENDIF
    xor eax, eax
    ret
.ENDIF
    .IF showPlayButton != 0 
    movsx eax, WORD PTR lParam
    movsx edx, WORD PTR lParam[2]
    .IF eax >= playButtonX && edx >= playButtonY
        mov ecx, playButtonX
        add ecx, playButtonWidth
        .IF eax < ecx
            mov ecx, playButtonY
            add ecx, playButtonHeight
            .IF edx < ecx
            .IF playButtonPressed == 0
                mov playButtonPressed, 1
                INVOKE InvalidateRect, hWnd, NULL, FALSE
                INVOKE SetTimer, hWnd, TIMER_START_GAME, 100, NULL
            .ENDIF
            .ENDIF
        .ENDIF
    .ENDIF
    .ENDIF
    ;checks the how to play button only while it is visible
    .IF showHowtoplayButton != 0
    movsx eax, WORD PTR lParam
    movsx edx, WORD PTR lParam[2]
    .IF eax >= howtoplayButtonX && edx >= howtoplayButtonY
        mov ecx, howtoplaybuttonX
        add ecx, howtoplayButtonWidth
        .IF eax < ecx
            mov ecx, howtoplayButtonY
            add ecx, howtoplayButtonHeight
            .IF edx < ecx
            .IF howtoplayButtonPressed == 0
                mov howtoplayButtonPressed, 1
                INVOKE InvalidateRect, hWnd, NULL, FALSE
                INVOKE SetTimer, hWnd, TIMER_HOWTOPLAY_MENU, 100, NULL
            .ENDIF
            .ENDIF
        .ENDIF
    .ENDIF
    .ENDIF
    xor eax, eax
    ret
    ;draws the background first, then whichever screen assets are enabled
    .ELSEIF uMsg == WM_PAINT
        INVOKE BeginPaint, hWnd, ADDR ps
        .IF hbackgroundImage != 0
            INVOKE CreateCompatibleDC, ps.paintDC
            mov memoryDC, eax
            .IF memoryDC != 0
                INVOKE GetClientRect, hWnd, ADDR rc
                mov eax, rc.right
                mov backgroundWidth, eax
                mov eax, rc.bottom
                mov backgroundHeight, eax
                INVOKE SelectObject, memoryDC, hbackgroundImage
                mov oldBitmap, eax
               INVOKE StretchBlt, ps.paintDC, 0, 0, backgroundWidth, backgroundHeight, memoryDC, 0, 0, 1920, 1080, 00CC0020h
            INVOKE SelectObject, memoryDC, oldBitmap
            INVOKE DeleteDC, memoryDC
        .ENDIF
    .ENDIF
    ;draws the live score with the custom font and no solid text background
    .IF showScore != 0 && hFont != 0
        INVOKE GetClientRect, hWnd, ADDR scoreRect
        ScaleValue scoreRect.top, 30
        ScaleValue scoreRect.bottom, 110
        INVOKE SelectObject, ps.paintDC, hFont
        mov oldFont, eax
        INVOKE SetBkMode, ps.paintDC, 1
        mov eax, score
        INVOKE wsprintfA, ADDR scoreDrawText, ADDR scoreDrawFormat, eax
        INVOKE DrawTextA, ps.paintDC, ADDR scoreDrawText, -1,
        ADDR scoreRect, 0021h
        INVOKE SelectObject, ps.paintDC, oldFont
    .ENDIF
     ;draws the live score with the custom font and no solid text background
    .IF showTimer != 0 && hFont != 0
        INVOKE GetClientRect, hWnd, ADDR timerRect
        ScaleValue timerRect.top, 130
        mov eax, timerRect.bottom
        sub eax, timerRect.top
        mov timerRect.top, eax
        ScaleValue timerRect.bottom, 80
        mov eax, timerRect.top
        add eax, timerRect.bottom
        mov timerRect.bottom, eax
        INVOKE SelectObject, ps.paintDC, hFont
        mov oldFont, eax
        INVOKE SetBkMode, ps.paintDC, 1
        mov eax, TIMER_GAME_COUNT
        INVOKE wsprintfA, ADDR timerDrawText, ADDR timerDrawFormat, eax
        INVOKE DrawTextA, ps.paintDC, ADDR timerDrawText, -1,
        ADDR timerRect, 0021h
        INVOKE SelectObject, ps.paintDC, oldFont  
    .ENDIF
    ;draws the saved high score on the menu
    .IF showHighScore != 0 && hFont != 0
        INVOKE GetClientRect, hWnd, ADDR highScoreRect
        ScaleValue highScoreRect.top, 580
        ScaleValue highScoreRect.bottom, 640
        INVOKE SelectObject, ps.paintDC, hFont
        mov oldFont, eax
        INVOKE SetBkMode, ps.paintDC, 1
        mov eax, highScore
        INVOKE wsprintfA, ADDR highScoreDrawText, ADDR highScoreDrawFormat, eax
        INVOKE DrawTextA, ps.paintDC, ADDR highScoreDrawText, -1,
        ADDR highScoreRect, 0021h
        INVOKE SelectObject, ps.paintDC, oldFont  
    .ENDIF
    ;draws the decorative menu hill
    .IF showTitleMoleHillImage != 0 && hmoleHillImage != 0
        INVOKE CreateCompatibleDC, ps.paintDC
            mov memoryDC, eax
            .IF memoryDC != 0
                INVOKE SelectObject, memoryDC, hmoleHillImage
                mov oldBitmap, eax
                ScaleValue moleHilltitleImageY, 650
                ScaleValue moleHilltitleImageX, 300
                ScaleValue moleHillImageWidth, 280
                ScaleValue moleHillImageHeight, 190
                INVOKE TransparentBlt, ps.paintDC, moleHilltitleImageX, moleHilltitleImageY, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                INVOKE SelectObject, memoryDC, oldBitmap
                INVOKE DeleteDC, memoryDC
            .ENDIF
     .ENDIF
     ;draws the nine hills behind the clickable target controls
     .IF showGameMoleHillImage != 0 && hmoleHillImage != 0
        INVOKE CreateCompatibleDC, ps.paintDC
            mov memoryDC, eax
            .IF memoryDC != 0
                INVOKE SelectObject, memoryDC, hmoleHillImage
                mov oldBitmap, eax
                ScaleValue moleHillImageWidth, 190
                ScaleValue moleHillImageHeight, 100
                INVOKE GetClientRect, hMainWnd, ADDR rc
                mov eax, rc.right
                sub eax, holeSize
                shr eax, 1
                mov molecenterX, eax
                mov eax, rc.bottom
                sub eax, holeSize
                shr eax, 1
                add eax, 20
                mov molecenterY, eax
                INVOKE TransparentBlt, ps.paintDC, moleCenterX, moleCenterY, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                mov eax, moleCenterX
                mov ebx, moleCenterY
                sub ebx, holeGapY
                INVOKE TransparentBlt, ps.paintDC, eax, ebx, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                mov eax, moleCenterX
                mov ebx, moleCenterY
                sub eax, holeGapX
                sub ebx, holegapy
                INVOKE TransparentBlt, ps.paintDC, eax, ebx, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                mov eax, moleCenterX
                mov ebx, moleCenterY
                add eax, holegapx
                sub ebx, holegapy
                INVOKE TransparentBlt, ps.paintDC, eax, ebx, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                mov eax, molecenterx
                mov ebx, molecentery
                sub eax, holegapx
                INVOKE TransparentBlt, ps.paintDC, eax, ebx, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                mov eax, molecenterx
                mov ebx, molecentery
                add eax, holegapx
                INVOKE TransparentBlt, ps.paintDC, eax, ebx, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                mov eax, molecenterx
                mov ebx, molecentery
                sub eax, holegapx
                add ebx, holegapy
                INVOKE TransparentBlt, ps.paintDC, eax, ebx, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                mov eax, molecenterx
                mov ebx, molecentery
                add ebx, holegapy
                INVOKE TransparentBlt, ps.paintDC, eax, ebx, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                mov eax, molecenterx
                mov ebx, molecentery
                add eax, holegapx
                add ebx, holegapy
                INVOKE TransparentBlt, ps.paintDC, eax, ebx, moleHillImageWidth, moleHillImageHeight,memoryDC, 0, 0, 280, 190, 00000000h
                INVOKE SelectObject, memoryDC, oldBitmap
                INVOKE DeleteDC, memoryDC
            .ENDIF
     .ENDIF
     ;draws the centered title bitmap
     .IF showTitle != 0 && hTitleImage != 0
        INVOKE CreateCompatibleDC, ps.paintDC
            mov memoryDC, eax
            .IF memoryDC != 0
                INVOKE SelectObject, memoryDC, htitleImage
                mov oldBitmap, eax
                ScaleValue titleY, 50
                ScaleValue titleWidth, 880
                ScaleValue titleHeight, 490
                INVOKE GetClientRect, hWnd, ADDR rc
                mov eax, rc.right
                sub eax, titleWidth
                shr eax, 1
                mov titleX, eax
                INVOKE TransparentBlt, ps.paintDC, titleX, titleY, titleWidth, TitleHeight,memoryDC, 0, 0, 880, 490, 00000000h
            .ENDIF
            INVOKE SelectObject, memoryDC, oldBitmap
            INVOKE DeleteDC, memoryDC
            ;draws the normal or pressed play sprite
            .IF showPlayButton != 0 && hPlayButton != 0
                INVOKE CreateCompatibleDC, ps.paintDC
                mov memoryDC, eax
                .IF memoryDC != 0
                    .IF playButtonPressed != 0
                        INVOKE SelectObject, memoryDC, hpressedPlayButtonImage
                    .ELSE
                        INVOKE SelectObject, memoryDC, hplayButton
                    .ENDIF
                    mov oldBitmap, eax
                    ScaleValue playButtonY, 660
                    ScaleValue playButtonWidth, 270
                    ScaleValue playButtonHeight, 110
                    INVOKE GetClientRect, hWnd, ADDR rc
                    mov eax, rc.right
                    sub eax, playButtonWidth
                    shr eax, 1
                    mov playButtonX, eax
                    INVOKE TransparentBlt, ps.paintDC, playButtonX, playButtonY, playButtonWidth, playButtonHeight,memoryDC, 0, 0, 270, 110, 00000000h
                    INVOKE SelectObject, memoryDC, oldBitmap
                    INVOKE DeleteDC, memoryDC
                .ENDIF
            .ENDIF
            ;draws the normal or pressed how to play sprite
            .IF showhowtoPlayButton != 0 && hhowtoPlayButton != 0
                INVOKE CreateCompatibleDC, ps.paintDC
                mov memoryDC, eax
                .IF memoryDC != 0
                    .IF howtoplayButtonPressed != 0
                        INVOKE SelectObject, memoryDC, hhowtoPlayButtonPressedImage
                    .ELSE
                        INVOKE SelectObject, memoryDC, hhowtoplayButton
                    .ENDIF
                    mov oldBitmap, eax
                    ScaleValue howtoplayButtonY, 810
                    ScaleValue howtoplayButtonWidth, 450
                    ScaleValue howtoplayButtonHeight, 110
                    INVOKE GetClientRect, hWnd, ADDR rc
                    mov eax, rc.right
                    sub eax, howtoplayButtonWidth
                    shr eax, 1
                    mov howtoplayButtonX, eax
                    INVOKE TransparentBlt, ps.paintDC, howtoplayButtonX, howtoplayButtonY, howtoplayButtonWidth, howtoplayButtonHeight,memoryDC, 0, 0, 450, 110, 00000000h
                    INVOKE SelectObject, memoryDC, oldBitmap
                    INVOKE DeleteDC, memoryDC
                .ENDIF
            .ENDIF
        .ENDIF
         ;how to play page drawing
            .IF showHowToPage != 0
                ScaleValue helpImageSize, 220
                ScaleValue helpImageY, 320
                ScaleValue helpColumnGap, 500
                INVOKE GetClientRect, hWnd, ADDR rc
                mov eax, rc.right
                sub eax, helpImageSize
                shr eax, 1
                mov helpBadX, eax
                sub eax, helpColumnGap
                mov helpNormalX, eax
                mov eax, helpBadX
                add eax, helpColumnGap
                mov helpGoodX, eax
                INVOKE CreateCompatibleDC, ps.paintDC
                mov memoryDC, eax
                .IF memoryDC != 0
                .IF hHelpNormal != 0
                INVOKE SelectObject, memoryDC, hHelpNormal
                mov oldBitmap, eax
                INVOKE StretchBlt, ps.paintDC, helpNormalX, helpImageY, helpImageSize, helpImageSize, memoryDC, 0, 0, 200, 200, 00CC0020h
                INVOKE SelectObject, memoryDC, oldBitmap
            .ENDIF
            .IF hHelpBad != 0
                INVOKE SelectObject, memoryDC, hHelpBad
                mov oldBitmap, eax
                INVOKE StretchBlt, ps.paintDC, helpBadX, helpImageY, helpImageSize, helpImageSize, memoryDC, 0, 0, 200, 200, 00CC0020h
                INVOKE SelectObject, memoryDC, oldBitmap
            .ENDIF
            .IF hHelpGood != 0
                INVOKE SelectObject, memoryDC, hHelpGood
                mov oldBitmap, eax
                INVOKE StretchBlt, ps.paintDC,helpGoodX, helpImageY,helpImageSize, helpImageSize, memoryDC, 0, 0, 200, 200, 00CC0020h
                INVOKE SelectObject, memoryDC, oldBitmap
           .ENDIF
           INVOKE DeleteDC, memoryDC
    .ENDIF
    .IF hFont != 0
        INVOKE SelectObject, ps.paintDC, hFont
        mov oldFont, eax
    .ENDIF
    INVOKE SetBkMode, ps.paintDC, 1
    ;sets the vertical text area below the images. Each label gets its image column width
    ScaleValue helpRect.top, 580
    ScaleValue helpRect.bottom, 690
    mov eax, helpNormalX
    mov helpRect.left, eax
    add eax, helpImageSize
    mov helpRect.right, eax
    INVOKE DrawTextA, ps.paintDC, ADDR helpNormalPoints,-1, ADDR helpRect, 0021h
    mov eax, helpBadX
    mov helpRect.left, eax
    add eax, helpImageSize
    mov helpRect.right, eax
    INVOKE DrawTextA, ps.paintDC, ADDR helpBadPoints,-1, ADDR helpRect, 0021h
    mov eax, helpGoodX
    mov helpRect.left, eax
    add eax, helpImageSize
    mov helpRect.right, eax
    INVOKE DrawTextA, ps.paintDC, ADDR helpGoodPoints, -1, ADDR helpRect, 0021h
    .IF hFont != 0
        INVOKE SelectObject, ps.paintDC, oldFont
    .ENDIF
    ScaleValue backWidth, 220
    ScaleValue backHeight, 110
    ScaleValue backY, 820
    mov eax, rc.right
    sub eax, backWidth
    shr eax, 1
    mov backX, eax
    ;draws the help page back button
    .IF hBackImage != 0
        INVOKE CreateCompatibleDC, ps.paintDC
        mov memoryDC, eax
        .IF memoryDC != 0
            .IF backButtonPressed != 0 && hBackPressedImage != 0
                INVOKE SelectObject, memoryDC, hBackPressedImage
            .ELSE
                INVOKE SelectObject, memoryDC, hBackImage
            .ENDIF
            mov oldBitmap, eax
            INVOKE TransparentBlt, ps.paintDC,backX, backY, backWidth, backHeight,memoryDC, 0, 0, 220, 110, 00000000h
            INVOKE SelectObject, memoryDC, oldBitmap
            INVOKE DeleteDC, memoryDC
        .ENDIF
    .ENDIF
.ENDIF
         
        INVOKE EndPaint, hWnd, ADDR ps
        xor eax, eax
        ret
    .ELSEIF uMsg == WM_SETCURSOR
        mov eax, lParam
        and eax, 0FFFFH
            .IF hhamer != 0
                INVOKE SetCursor, hhamer
                mov eax, TRUE
                ret
            .ENDIF
            ;handles click notifications from the silaghi child controls
    .ELSEIF uMsg == WM_COMMAND
        mov eax, wParam
        shr eax, 16
        .IF ax == STN_CLICKED
            INVOKE PlaySoundEffect,ADDR whackVoices,whackVoicesCreated,pwhackSamples,whackAudioBytes
            mov whackPlayResult, eax
            mov eax, wParam
            and eax, 0FFFFh 
            .IF eax == 1
                .IF hole1Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole1Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
                INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole1, SW_HIDE
                INVOKE RandomPicture, 1
                INVOKE KillTimer, hWnd, TIMER_HOLE1LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE1RETURN, 3000, NULL
            .ELSEIF eax == 2
                .IF hole2Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole2Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
                INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole2, SW_HIDE
                INVOKE RandomPicture, 2
                INVOKE KillTimer, hWnd, TIMER_HOLE2LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE2RETURN, 3000, NULL
            .ELSEIF eax == 3
                .IF hole3Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole3Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
                INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole3, SW_HIDE
                INVOKE RandomPicture, 3
                INVOKE KillTimer, hWnd, TIMER_HOLE3LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE3RETURN, 3000, NULL
            .ELSEIF eax == 4
                .IF hole4Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole4Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
                INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole4, SW_HIDE
                INVOKE RandomPicture, 4
                INVOKE KillTimer, hWnd, TIMER_HOLE4LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE4RETURN, 3000, NULL
            .ELSEIF eax == 5
                .IF hole5Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole5Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
                INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole5, SW_HIDE
                INVOKE RandomPicture, 5
                INVOKE KillTimer, hWnd, TIMER_HOLE5LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE5RETURN, 3000, NULL
            .ELSEIF eax == 6
                .IF hole6Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole6Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
               INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole6, SW_HIDE
                INVOKE RandomPicture, 6
                INVOKE KillTimer, hWnd, TIMER_HOLE6LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE6RETURN, 3000, NULL
            .ELSEIF eax == 7
                .IF hole7Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole7Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
                INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole7, SW_HIDE
                INVOKE RandomPicture, 7
                INVOKE KillTimer, hWnd, TIMER_HOLE7LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE7RETURN, 3000, NULL
            .ELSEIF eax == 8
                .IF hole8Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole8Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
                INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole8, SW_HIDE
                INVOKE RandomPicture, 8
                INVOKE KillTimer, hWnd, TIMER_HOLE8LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE8RETURN, 3000, NULL
            .ELSEIF eax == 9
                .IF hole9Type == TYPE_EVIL
                    .IF score > 0
                        dec score
                    .ENDIF
                .ELSEIF hole9Type == TYPE_GOOD
                    add score, 10
                .ELSE
                    inc score
                .ENDIF
                INVOKE InvalidateRect, hWnd, ADDR scoreRect, FALSE
                INVOKE ShowWindow, hHole9, SW_HIDE
                INVOKE RandomPicture, 9
                INVOKE KillTimer, hWnd, TIMER_HOLE9LEAVE
                INVOKE SetTimer, hWnd, TIMER_HOLE9RETURN, 3000, NULL
            .ENDIF
            xor eax, eax
        .ENDIF
        ;handles menu animations first, then gameplay timers
    .ELSEIF uMsg == WM_TIMER
    ;back animation finished. Stops its timer and returns to the menu if still on the help page
        .IF wParam == TIMER_BACK_MENU
            INVOKE KillTimer, hWnd, TIMER_BACK_MENU
        .IF showHowToPage != 0 && backButtonPressed != 0
            mov backButtonPressed, 0
            call CreateStartMenu
        .ENDIF
    xor eax, eax
    ret
.ENDIF
;play animation finished. Starts a game only if play is still active and no game is running
        .IF wParam == TIMER_START_GAME
        INVOKE KillTimer, hWnd, TIMER_START_GAME
        .IF gameRunning == 0 && showPlayButton != 0 && playButtonPressed != 0
            mov playButtonPressed, 0
            call CreateGame
            call StartGame
    .ENDIF
    xor eax, eax
    ret
.ENDIF
;how to play animation finished. Opens the page only if its menu button is still active
        .IF wParam == TIMER_HOWTOPLAY_MENU
        INVOKE KillTimer, hWnd, TIMER_HOWTOPLAY_MENU
        .IF gameRunning == 0 && showHowToPlayButton != 0
            call CreateHowToPlayMenu
        .ENDIF
    xor eax, eax
    ret
.ENDIF
;ignores all gameplay timer messages when outside a round
        .IF gameRunning == 0
            xor eax, eax
            ret
        .ENDIF
        ;shows a returning target and starts its 1 second leave timer. Same pattern for all nine holes
        .IF wParam == TIMER_HOLE1RETURN
            INVOKE ShowWindow, hHole1, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE1RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE1LEAVE, 1000, NULL
        .ELSEIF wParam == TIMER_HOLE2RETURN
            INVOKE ShowWindow, hHole2, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE2RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE2LEAVE, 1000, NULL
        .ELSEIF wParam == TIMER_HOLE3RETURN
            INVOKE ShowWindow, hHole3, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE3RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE3LEAVE, 1000, NULL
        .ELSEIF wParam == TIMER_HOLE4RETURN
            INVOKE ShowWindow, hHole4, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE4RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE4LEAVE, 1000, NULL
        .ELSEIF wParam == TIMER_HOLE5RETURN
            INVOKE ShowWindow, hHole5, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE5RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE5LEAVE, 1000, NULL
        .ELSEIF wParam == TIMER_HOLE6RETURN
            INVOKE ShowWindow, hHole6, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE6RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE6LEAVE, 1000, NULL
        .ELSEIF wParam == TIMER_HOLE7RETURN
            INVOKE ShowWindow, hHole7, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE7RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE7LEAVE, 1000, NULL
        .ELSEIF wParam == TIMER_HOLE8RETURN
            INVOKE ShowWindow, hHole8, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE8RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE8LEAVE, 1000, NULL
        .ELSEIF wParam == TIMER_HOLE9RETURN
            INVOKE ShowWindow, hHole9, SW_SHOW
            INVOKE KillTimer, hWnd, TIMER_HOLE9RETURN
            INVOKE SetTimer, hWnd, TIMER_HOLE9LEAVE, 1000, NULL
            ;hides a missed target, picks its next type and schedules a random return. Same pattern for all nine holes
        .ELSEIF wParam == TIMER_HOLE1LEAVE
            INVOKE ShowWindow, hHole1, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE1LEAVE
            call RandomTimer
            INVOKE RandomPicture, 1
            INVOKE SetTimer, hWnd, TIMER_HOLE1RETURN, eax, NULL
        .ELSEIF wParam == TIMER_HOLE2LEAVE
            INVOKE ShowWindow, hHole2, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE2LEAVE
            call RandomTimer
            INVOKE RandomPicture, 2
            INVOKE SetTimer, hWnd, TIMER_HOLE2RETURN, eax, NULL
        .ELSEIF wParam == TIMER_HOLE3LEAVE
            INVOKE ShowWindow, hHole3, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE3LEAVE
            call RandomTimer
            INVOKE RandomPicture, 3
            INVOKE SetTimer, hWnd, TIMER_HOLE3RETURN, eax, NULL
        .ELSEIF wParam == TIMER_HOLE4LEAVE
            INVOKE ShowWindow, hHole4, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE4LEAVE
            call RandomTimer
            INVOKE RandomPicture, 4
            INVOKE SetTimer, hWnd, TIMER_HOLE4RETURN, eax, NULL
        .ELSEIF wParam == TIMER_HOLE5LEAVE
            INVOKE ShowWindow, hHole5, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE5LEAVE
            Call RandomTimer
            INVOKE RandomPicture, 5
            INVOKE SetTimer, hWnd, TIMER_HOLE5RETURN, eax, NULL
        .ELSEIF wParam == TIMER_HOLE6LEAVE
            INVOKE ShowWindow, hHole6, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE6LEAVE
            call RandomTimer
            INVOKE RandomPicture, 6
            INVOKE SetTimer, hWnd, TIMER_HOLE6RETURN, eax, NULL
        .ELSEIF wParam == TIMER_HOLE7LEAVE
            INVOKE ShowWindow, hHole7, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE7LEAVE
            call RandomTimer
            INVOKE RandomPicture, 7
            INVOKE SetTimer, hWnd, TIMER_HOLE7RETURN, eax, NULL
        .ELSEIF wParam == TIMER_HOLE8LEAVE
            INVOKE ShowWindow, hHole8, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE8LEAVE
            call RandomTimer
            INVOKE RandomPicture, 8
            INVOKE SetTimer, hWnd, TIMER_HOLE8RETURN, eax, NULL
        .ELSEIF wParam == TIMER_HOLE9LEAVE
            INVOKE ShowWindow, hHole9, SW_HIDE
            INVOKE KillTimer, hWnd, TIMER_HOLE9LEAVE
            call RandomTimer
            INVOKE RandomPicture, 9
            INVOKE SetTimer, hWnd, TIMER_HOLE9RETURN, eax, NULL
            ;one second passed. Decreases time left and requests the countdown redraw
        .ELSEIF wParam == TIMER_GAME
            dec TIMER_GAME_COUNT
            INVOKE InvalidateRect, hWnd, ADDR timerRect, FALSE
            .IF TIMER_GAME_COUNT <= 0
                Call EndGame
                Call CreateStartMenu
            .ENDIF
        .ENDIF
    xor eax, eax
    .ELSE
        INVOKE DefWindowProc, hWnd, uMsg, wParam, lParam
    .ENDIF
    ret
WinProc ENDP
;gets a random type for the hole and changes its picture. Saves eax so a random timer value is not lost
RandomPicture PROC, holeNumber:DWORD 
    push EAX
    mov eax, 10
    call RandomRange
    inc eax
    ;1 through 6 gives normal (60 percent)
    .IF eax <= 6
        .IF holeNumber == 1
            INVOKE SendMessageA, hHole1, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole1Type, TYPE_NORMAL
        .ELSEIF holeNumber == 2
            INVOKE SendMessageA, hHole2, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole2Type, TYPE_NORMAL
        .ELSEIF holeNumber == 3
            INVOKE SendMessageA, hHole3, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole3Type, TYPE_NORMAL
        .ELSEIF holeNumber == 4
            INVOKE SendMessageA, hHole4, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole4Type, TYPE_NORMAL
        .ELSEIF holeNumber == 5
            INVOKE SendMessageA, hHole5, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole5Type, TYPE_NORMAL
        .ELSEIF holeNumber == 6
            INVOKE SendMessageA, hHole6, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole6Type, TYPE_NORMAL
        .ELSEIF holeNumber == 7
            INVOKE SendMessageA, hHole7, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole7Type, TYPE_NORMAL
        .ELSEIF holeNumber == 8
            INVOKE SendMessageA, hHole8, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole8Type, TYPE_NORMAL
        .ELSEIF holeNumber == 9
            INVOKE SendMessageA, hHole9, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
            mov hole9Type, TYPE_NORMAL
        .ENDIF
        ;7 through 9 gives evil (30 percent)
    .ELSEIF eax <= 9 && eax > 6
        .IF holeNumber == 1
            INVOKE SendMessageA, hHole1, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole1Type, TYPE_EVIL
        .ELSEIF holeNumber == 2
            INVOKE SendMessageA, hHole2, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole2Type, TYPE_EVIL
        .ELSEIF holeNumber == 3
            INVOKE SendMessageA, hHole3, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole3Type, TYPE_EVIL
        .ELSEIF holeNumber == 4
            INVOKE SendMessageA, hHole4, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole4Type, TYPE_EVIL
        .ELSEIF holeNumber == 5
            INVOKE SendMessageA, hHole5, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole5Type, TYPE_EVIL
        .ELSEIF holeNumber == 6
            INVOKE SendMessageA, hHole6, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole6Type, TYPE_EVIL
        .ELSEIF holeNumber == 7
            INVOKE SendMessageA, hHole7, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole7Type, TYPE_EVIL
        .ELSEIF holeNumber == 8
            INVOKE SendMessageA, hHole8, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole8Type, TYPE_EVIL
        .ELSEIF holeNumber == 9
            INVOKE SendMessageA, hHole9, STM_SETIMAGE, IMAGE_BITMAP, hBadSilaghi
            mov hole9Type, TYPE_EVIL
        .ENDIF
        ;10 gives good (10 percent)
    .ELSEIF eax == 10
        .IF holeNumber == 1
            INVOKE SendMessageA, hHole1, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole1Type, TYPE_GOOD
        .ELSEIF holeNumber == 2
            INVOKE SendMessageA, hHole2, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole2Type, TYPE_GOOD
        .ELSEIF holeNumber == 3
            INVOKE SendMessageA, hHole3, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole3Type, TYPE_GOOD
        .ELSEIF holeNumber == 4
            INVOKE SendMessageA, hHole4, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole4Type, TYPE_GOOD
        .ELSEIF holeNumber == 5
            INVOKE SendMessageA, hHole5, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole5Type, TYPE_GOOD
        .ELSEIF holeNumber == 6
            INVOKE SendMessageA, hHole6, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole6Type, TYPE_GOOD
        .ELSEIF holeNumber == 7
            INVOKE SendMessageA, hHole7, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole7Type, TYPE_GOOD
        .ELSEIF holeNumber == 8
            INVOKE SendMessageA, hHole8, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole8Type, TYPE_GOOD
        .ELSEIF holeNumber == 9
            INVOKE SendMessageA, hHole9, STM_SETIMAGE, IMAGE_BITMAP, hGoodSilaghi
            mov hole9Type, TYPE_GOOD
        .ENDIF
    .ENDIF
pop EAX
ret
RandomPicture ENDP
;gets a random delay from 500 to 3000 milliseconds. Returns it in eax
RandomTimer PROC
    mov eax, 3000
    sub eax, 500
    inc eax
    call RandomRange
    add eax, 500
    ret
RandomTimer ENDP
;switches to gameplay, resets the hole types and starts the hole timers and countdown
StartGame PROC
    mov showScore, 1
    mov showTimer, 1
    mov showGameMoleHillImage, 1
    mov gamerunning, 1
    mov showPlayButton, 0
    mov showHighScore, 0
    mov showTitle, 0
    mov showhowtoPlayButton, 0
    mov showTitleMoleHillImage, 0
    INVOKE InvalidateRect, hMainWnd, NULL, FALSE
    INVOKE ShowWindow, htempPlayButton, SW_HIDE
    INVOKE ShowWindow, htempGameTitle, SW_HIDE
    INVOKE ShowWindow, hhighScore, SW_HIDE
    INVOKE ShowWindow, hhighScoreMessage, SW_HIDE
    INVOKE ShowWindow, hHole1, SW_HIDE
    INVOKE ShowWindow, hHole2, SW_HIDE
    INVOKE ShowWindow, hHole3, SW_HIDE
    INVOKE ShowWindow, hHole4, SW_HIDE
    INVOKE ShowWindow, hHole5, SW_HIDE
    INVOKE ShowWindow, hHole6, SW_HIDE
    INVOKE ShowWindow, hHole7, SW_HIDE
    INVOKE ShowWindow, hHole8, SW_HIDE
    INVOKE ShowWindow, hHole9, SW_HIDE
    mov hole1Type, TYPE_NORMAL
    mov hole2Type, TYPE_NORMAL
    mov hole3Type, TYPE_NORMAL
    mov hole4Type, TYPE_NORMAL
    mov hole5Type, TYPE_NORMAL
    mov hole6Type, TYPE_NORMAL
    mov hole7Type, TYPE_NORMAL
    mov hole8Type, TYPE_NORMAL
    mov hole9Type, TYPE_NORMAL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE1RETURN, eax, NULL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE2RETURN, eax, NULL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE3RETURN, eax, NULL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE4RETURN, eax, NULL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE5RETURN, eax, NULL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE6RETURN, eax, NULL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE7RETURN, eax, NULL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE8RETURN, eax, NULL
    call RandomTimer
    INVOKE SetTimer, hMainWnd, TIMER_HOLE9RETURN, eax, NULL
    INVOKE SetTimer, hMainWnd, TIMER_GAME, 1000, NULL
    ret
StartGame ENDP
;locks resizing and creates the 3x3 grid using the current scale and window size
CreateGame PROC uses eax 
INVOKE GetWindowLongA, hMainWnd, GWL_STYLE
mov savedWindowStyle, eax 
and eax, NOT (WS_THICKFRAME OR WS_MAXIMIZEBOX)
INVOKE SetWindowLongA, hMainWnd, GWL_STYLE, eax
INVOKE SetWindowPos, hMainWnd, NULL, 0, 0, 0, 0, 0037h
ScaleValue holeSize, 150
ScaleValue holeGapX, 225
ScaleValue holeGapY, 300
.IF holeSize == 0
    mov holeSize, 1
.ENDIF
INVOKE GetClientRect, hMainWnd, ADDR rc
mov ecx, holeSize
shr ecx, 1
mov eax, rc.right
shr eax, 1
sub eax, ecx
mov winWidth, eax
mov eax, rc.bottom
shr eax, 1
sub eax, ecx
mov winHeight, eax
INVOKE LoadImageA, NULL, ADDR silaghiImage, IMAGE_BITMAP, holeSize, holeSize, LR_LOADFROMFILE
mov hNormalSilaghi, eax
INVOKE LoadImageA, NULL, ADDR goodSilaghiImage, IMAGE_BITMAP, holeSize, holeSize, LR_LOADFROMFILE
mov hGoodSilaghi, eax
INVOKE LoadImageA, NULL, ADDR evilSilaghiImage, IMAGE_BITMAP, holeSize, holeSize, LR_LOADFROMFILE
mov hBadSilaghi, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 5, hInstance, NULL
mov hHole5, eax
mov eax, holeGapY
sub winHeight, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 2, hInstance, NULL
mov hHole2, eax
mov eax, holeGapX
sub winWidth, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 1, hInstance, NULL
mov hHole1, eax
mov eax, holeGapY
add winHeight, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 4, hInstance, NULL
mov hHole4, eax
mov eax, holeGapY
add winHeight, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 7, hInstance, NULL
mov hHole7, eax
mov eax, holeGapX
add winWidth, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 8, hInstance, NULL
mov hHole8, eax
mov eax, holeGapX
add winWidth, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 9, hInstance, NULL
mov hHole9, eax
mov eax, holeGapY 
sub winHeight, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 6, hInstance, NULL
mov hHole6, eax
mov eax, holeGapY 
sub winHeight, eax
INVOKE CreateWindowEx, 0, ADDR staticClass, NULL, WS_CHILD OR WS_VISIBLE OR SS_BITMAP OR SS_NOTIFY, winWidth, winHeight, holeSize, holeSize, hMainWnd, 3, hInstance, NULL
mov hHole3, eax
INVOKE SendMessageA, hHole1, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE SendMessageA, hHole2, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE SendMessageA, hHole3, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE SendMessageA, hHole4, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE SendMessageA, hHole5, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE SendMessageA, hHole6, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE SendMessageA, hHole7, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE SendMessageA, hHole8, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE SendMessageA, hHole9, STM_SETIMAGE, IMAGE_BITMAP, hNormalSilaghi
INVOKE InvalidateRect, hMainWnd, ADDR scoreRect, FALSE
INVOKE InvalidateRect, hMainWnd, ADDR timerRect, FALSE
INVOKE ShowWindow, hMainWnd, SW_SHOW
INVOKE UpdateWindow, hMainWnd
ret
CreateGame ENDP
;ends the round. Restores resizing, removes the targets, stops timers and updates the high score
EndGame PROC
INVOKE SetWindowLongA, hMainWnd, GWL_STYLE, savedWindowStyle
INVOKE SetWindowPos, hMainWnd, NULL, 0, 0, 0, 0, 0037h
mov showTimer, 0
mov showScore, 0
mov showGameMoleHillImage, 0
mov gamerunning, 0
INVOKE InvalidateRect, hMainWnd, NULL, FALSE
.IF hHole1 != 0
    INVOKE DestroyWindow, hHole1
    mov hHole1, 0
.ENDIF
.IF hHole2 != 0
    INVOKE DestroyWindow, hHole2
    mov hHole2, 0
.ENDIF
.IF hHole3 != 0
    INVOKE DestroyWindow, hHole3
    mov hHole3, 0
.ENDIF
.IF hHole4 != 0
    INVOKE DestroyWindow, hHole4
    mov hHole4, 0
.ENDIF
.IF hHole5 != 0
    INVOKE DestroyWindow, hHole5
    mov hHole5, 0
.ENDIF
.IF hHole6 != 0
    INVOKE DestroyWindow, hHole6
    mov hHole6, 0
.ENDIF
.IF hHole7 != 0
    INVOKE DestroyWindow, hHole7
    mov hHole7, 0
.ENDIF
.IF hHole8 != 0
    INVOKE DestroyWindow, hHole8
    mov hHole8, 0
.ENDIF
.IF hHole9 != 0
    INVOKE DestroyWindow, hHole9
    mov hHole9, 0
.ENDIF
.IF hNormalSilaghi != 0
    INVOKE DeleteObject, hNormalSilaghi
    mov hNormalSilaghi, 0
.ENDIF

.IF hGoodSilaghi != 0
    INVOKE DeleteObject, hGoodSilaghi
    mov hGoodSilaghi, 0
.ENDIF

.IF hBadSilaghi != 0
    INVOKE DeleteObject, hBadSilaghi
    mov hBadSilaghi, 0
.ENDIF 
INVOKE KillTimer, hMainWnd, TIMER_GAME
INVOKE KillTimer, hMainWnd, TIMER_HOLE1RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE2RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE3RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE4RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE5RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE6RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE7RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE8RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE9RETURN
INVOKE KillTimer, hMainWnd, TIMER_HOLE1LEAVE
INVOKE KillTimer, hMainWnd, TIMER_HOLE2LEAVE
INVOKE KillTimer, hMainWnd, TIMER_HOLE3LEAVE
INVOKE KillTimer, hMainWnd, TIMER_HOLE4LEAVE
INVOKE KillTimer, hMainWnd, TIMER_HOLE5LEAVE
INVOKE KillTimer, hMainWnd, TIMER_HOLE6LEAVE
INVOKE KillTimer, hMainWnd, TIMER_HOLE7LEAVE
INVOKE KillTimer, hMainWnd, TIMER_HOLE8LEAVE
INVOKE KillTimer, hMainWnd, TIMER_HOLE9LEAVE
;updates the high score only if this round beat it
mov eax, score
.IF eax > highScore
    mov highScore, eax
.ENDIF
mov score, 0
mov TIMER_GAME_COUNT, 30
ret
EndGame ENDP
;sets the flags to show the main menu and redraws the window
CreateStartMenu PROC
INVOKE KillTimer, hMainWnd, TIMER_BACK_MENU
mov backButtonPressed, 0
mov showHowToPage, 0
mov showPlayButton, 1
mov showHighScore, 1
mov showTitle, 1
mov showhowtoPlayButton, 1
mov showTitleMoleHillImage, 1
INVOKE InvalidateRect, hMainWnd, NULL, FALSE
INVOKE ShowWindow, hMainWnd, SW_SHOW
INVOKE UpdateWindow, hMainWnd
ret
CreateStartMenu ENDP
;checks the wav header and finds the format and audio chunks in the passed in file buffer
ParseWavSound PROC USES ebx esi edi, pWav:DWORD, wavBytes:DWORD, pFormat:DWORD, ppSamples:DWORD, pAudioBytes:DWORD
    LOCAL formatFound:DWORD
    mov formatFound, 0
    mov eax, ppSamples
    mov DWORD PTR [eax], 0
    mov eax, pAudioBytes
    mov DWORD PTR [eax], 0
    cmp wavBytes, 12
    jb wavParseFailed
    mov esi, pWav
    cmp DWORD PTR [esi], 46464952h
    jne wavParseFailed
    cmp DWORD PTR [esi + 8], 45564157h
    jne wavParseFailed
    mov eax, [esi + 4]
    add eax, 8
    jc wavParseFailed
    cmp eax, wavBytes
    ja wavParseFailed
    cmp eax, 12
    jb wavParseFailed
    mov ebx, esi
    add ebx, eax
    add esi, 12
    ;checks the wav header and finds the format and audio chunks in the passed in file buffer
nextGenericWavChunk:
    cmp esi, ebx
    je genericChunksFinished
    ja wavParseFailed
    mov eax, ebx
    sub eax, esi
    cmp eax, 8
    jb wavParseFailed
    mov edx, [esi + 4]
    lea edi, [esi + 8]
    mov eax, ebx
    sub eax, edi
    cmp edx, eax
    ja wavParseFailed
    ;fmt chunk found. Needs at least 16 bytes for the basic PCM format
    .IF DWORD PTR [esi] == 20746D66h
        cmp edx, 16
        jb wavParseFailed
        mov ecx, pFormat
        mov eax, [edi]
        mov [ecx], eax
        mov eax, [edi + 4]
        mov [ecx + 4], eax
        mov eax, [edi + 8]
        mov [ecx + 8], eax
        mov eax, [edi + 12]
        mov [ecx + 12], eax
        mov WORD PTR [ecx + 16], 0
        mov formatFound, 1
         ;data chunk found. Stores a pointer into the existing file buffer and its sample byte count
    .ELSEIF DWORD PTR [esi] == 61746164h
        mov ecx, ppSamples
        mov [ecx], edi
        mov ecx, pAudioBytes
        mov [ecx], edx
    .ENDIF
    ;rounds the chunk size up to an even number because RIFF chunks have padding for odd sizes
    mov eax, edx
    inc eax
    jc wavParseFailed
    and eax, 0FFFFFFFEh
    add esi, 8
    add esi, eax
    jmp nextGenericWavChunk
    ;makes sure both chunks were found and that the format is 16 bit PCM
genericChunksFinished:
    cmp formatFound, 1
    jne wavParseFailed
    mov ecx, pAudioBytes
    cmp DWORD PTR [ecx], 0
    je wavParseFailed
    mov ecx, pFormat
    cmp WORD PTR [ecx], 1       ; PCM
    jne wavParseFailed
    cmp WORD PTR [ecx + 14], 16 ; 16-bit samples
    jne wavParseFailed
    cmp WORD PTR [ecx + 2], 0   ; Channels
    je wavParseFailed
    cmp DWORD PTR [ecx + 4], 0  ; Sample rate
    je wavParseFailed
    mov eax, 1
    ret
    wavParseFailed:
    mov ecx, ppSamples
    mov DWORD PTR [ecx], 0
    mov ecx, pAudioBytes
    mov DWORD PTR [ecx], 0
    xor eax, eax
    ret
ParseWavSound ENDP
;creates the requested number of source voices and keeps track of how many succeeded
CreateSoundVoices PROC USES ebx esi edi,
    pFormat:DWORD, pVoices:DWORD,
    voiceCount:DWORD, pCreated:DWORD
    .IF pCreated == 0
        mov eax, 80070057h
        ret
    .ENDIF
    mov ecx, pCreated
    mov DWORD PTR [ecx], 0
    .IF pXAudio2 == 0 || pMasterVoice == 0
        mov eax, 80004005h
        ret
    .ENDIF
    .IF pFormat == 0 || pVoices == 0 || voiceCount == 0
        mov eax, 80070057h
        ret
    .ENDIF
     mov ebx, pXAudio2
    mov edi, pVoices
    mov esi, voiceCount
createNextSoundVoice:
    mov eax, [ebx]
    push 0
    push 0
    push 0
    push 40000000h
    push 0
    push pFormat
    push edi
    push ebx
    call DWORD PTR [eax + 20]
    test eax, eax
    js soundVoiceCreationFailed
    mov ecx, pCreated
    inc DWORD PTR [ecx]
    add edi, 4
    dec esi
    jnz createNextSoundVoice
    xor eax, eax
    ret
soundVoiceCreationFailed:
    ret
CreateSoundVoices ENDP
;looks for a voice with no queued buffers and submits the sound to it so effects can overlap
PlaySoundEffect PROC USES ebx esi edi,
    pVoices:DWORD, voiceCount:DWORD,
    pSamples:DWORD, audioBytes:DWORD
    LOCAL voiceState:HitVoiceState
    LOCAL soundBuffer:HitAudioBuffer
    .IF pVoices == 0 || voiceCount == 0
        mov eax, 80070057h
        ret
    .ENDIF
    .IF pSamples == 0 || audioBytes == 0
        mov eax, 80070057h
        ret
    .ENDIF
    mov edi, pVoices
    xor esi, esi
    ;checks each voice until one has no audio buffers queued
    checkNextSoundVoice:
    mov ebx, [edi + esi*4]
    test ebx, ebx
    jz advanceSoundVoice
    mov eax, [ebx]
    lea edx, voiceState
    push 100h
    push edx
    push ebx
    call DWORD PTR [eax + 100]
    cmp voiceState.buffersQueued, 0
    je submitSoundEffect
    advanceSoundVoice:
    inc esi
    cmp esi, voiceCount
    jb checkNextSoundVoice
    mov eax, 1
    ret
    ;clears the local buffer description before setting the sound data
submitSoundEffect:
    lea edi, soundBuffer
    mov ecx, SIZEOF HitAudioBuffer / 4
    xor eax, eax
    cld
    rep stosd
     mov soundBuffer.audioFlags, 40h
    mov eax, audioBytes
    mov soundBuffer.audioBytes, eax
    mov eax, pSamples
    mov soundBuffer.pAudioData, eax
    mov eax, [ebx]
    lea edx, soundBuffer
    push 0
    push edx
    push ebx
    ;SubmitSourceBuffer at byte offset 84 queues the samples for this voice
    call DWORD PTR [eax + 84]
    test eax, eax
    js soundEffectFinished
    mov eax, [ebx]
    push 0
    push 0
    push ebx
        ;Start at byte offset 76 starts processing the queued samples
    call DWORD PTR [eax + 76]
soundEffectFinished:
    ret
PlaySoundEffect ENDP
;loads the file into the buffer passed in. Returns the number of bytes read or 0 if it fails
LoadWavFile PROC pFilename:DWORD, pBuffer:DWORD, bufferCapacity:DWORD 
    LOCAL inputHandle:DWORD 
    LOCAL bytesLoaded:DWORD
    mov bytesLoaded, 0
    cmp bufferCapacity, 0
    je wavLoadFinished
    mov edx, pFilename
    call OpenInputFile
    cmp eax, -1
    je wavLoadFinished
    mov inputHandle, eax
    mov eax, inputHandle
    mov edx, pBuffer
    mov ecx, bufferCapacity
    call ReadFromFile
    jc wavCloseInput
    test eax, eax
    cmp eax, bufferCapacity
    jae wavCloseInput
    mov bytesLoaded, eax
    wavCloseInput:
    mov eax, inputHandle
    call CloseFile
    wavLoadFinished:
    mov eax, bytesLoaded
    ret
LoadWavFile ENDP
;stops menu transition timers and sets the flags to show the how to play page
CreateHowToPlayMenu PROC
    INVOKE KillTimer, hMainWnd, TIMER_BACK_MENU
    mov backButtonPressed, 0
    INVOKE KillTimer, hMainWnd, TIMER_START_GAME
    INVOKE KillTimer, hMainWnd, TIMER_HOWTOPLAY_MENU
    mov playButtonPressed, 0
    mov howToPlayButtonPressed, 0
    mov showTitle, 0
    mov showPlayButton, 0
    mov showHowToPlayButton, 0
    mov showHighScore, 0
    mov showTitleMoleHillImage, 0
    mov showGameMoleHillImage, 0
    mov showScore, 0
    mov showTimer, 0
    mov showHowToPage, 1
    INVOKE InvalidateRect, hMainWnd, NULL, FALSE
    ret
CreateHowToPlayMenu ENDP

end main