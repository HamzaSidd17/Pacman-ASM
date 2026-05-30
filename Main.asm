include Irvine32.inc
include macros.inc
.386
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

BUFFER_SIZE = 5000

IncludeLib Irvine32.lib
IncludeLib Kernel32.lib
IncludeLib User32.lib

.data
;start menu
prompt1 BYTE "Start Game",0
prompt2 BYTE "Highscores",0
prompt3 BYTE "Exit",0
prompt4 BYTE "Select Level [1(Press 1), 2(Press 2), 3(Press 3)] : ",0


;Game
strScore BYTE "Your score is: ",0
score WORD 0
level BYTE "1"
tempC DD 0
lastWall BYTE 0
lives BYTE 3
playerName BYTE ?

;GameGrid
Row0 BYTE 120 dup(1)
Row1 BYTE 1,54 dup(2),10 dup(1),54 dup(2),1
Row2 BYTE 1,2,0,24 dup(1),2,0,24 dup(1),2,0,10 dup(1),2,0,24 dup(1),2,0,24 dup(1),2,0,1
Row3 BYTE 1,2,0,1,22 dup(0),1,2,0,1,22 dup(0),1,2,0,10 dup(1),2,0,1,22 dup(0),1,2,0,1,22 dup(0),1,2,0,1
Row4 BYTE 1,2,0,24 dup(1),2,0,24 dup(1),14 dup(0),24 dup(1),2,0,24 dup(1),2,0,1
Row5 BYTE 1,118 dup(2),1
Row6 BYTE 1,2,0,24 dup(1),2,0,12 dup(1),2,0,34 dup(1),2,0,12 dup(1),2,0,24 dup(1),2,0,1
Row7 BYTE 1,2,0,24 dup(1),2,0,1,10 dup(0),1,2,0,34 dup(1),2,0,1,10 dup(0),1,2,0,24 dup(1),2,0,1
Row8 BYTE 1,2,0,24 dup(2),2,0,1,10 dup(0),1,14 dup(0),1,8 dup(0),1,14 dup(0),1,10 dup(0),1,2,0,24 dup(2),0,0,1
Row9 BYTE 1,26 dup(1),2,0,1,10 dup(0),13 dup(1),2,0,1,8 dup(0),1,2,0,13 dup(1),10 dup(0),1,2,0,26 dup(1),1
Row10 BYTE 1,25 dup(0),1,2,0,1,22 dup(0),1,2,0,1,8 dup(0),1,2,0,1,22 dup(0),1,2,0,1,25 dup(0),1
Row11 BYTE 1,25 dup(0),1,2,0,24 dup(1),2,0,10 dup(1),2,0,24 dup(1),2,0,1,25 dup(0),1
Row12 BYTE 1,25 dup(0),1,2,0,21 dup(0),1,19 dup(2),1,21 dup(0),2,1,25 dup(0),1
Row13 BYTE 1,26 dup(1),2,0,21 dup(0),21 dup(1),21 dup(0),2,26 dup(1),1
Row14 BYTE 1,118 dup(2),1
Row15 BYTE 1,26 dup(1),2,0,21 dup(0),21 dup(1),21 dup(0),2,26 dup(1),1
Row16 BYTE  1,25 dup(0),1,2,0,21 dup(0),1,19 dup(2),1,21 dup(0),2,1,25 dup(0),1
Row17 BYTE 1,25 dup(0),1,2,0,24 dup(1),2,0,10 dup(1),2,0,24 dup(1),2,0,1,25 dup(0),1
Row18 BYTE 1,25 dup(0),1,2,0,1,22 dup(0),1,2,0,1,8 dup(0),1,2,0,1,22 dup(0),1,2,0,1,25 dup(0),1
Row19 BYTE 1,26 dup(1),2,0,1,10 dup(0),13 dup(1),2,0,1,8 dup(0),1,2,0,13 dup(1),10 dup(0),1,2,0,26 dup(1),1
Row20 BYTE 1,2,0,24 dup(2),2,0,1,10 dup(0),1,14 dup(0),1,8 dup(0),1,14 dup(0),1,10 dup(0),1,2,0,24 dup(2),0,0,1
Row21 BYTE 1,2,0,24 dup(1),2,0,1,10 dup(0),1,2,0,34 dup(1),2,0,1,10 dup(0),1,2,0,24 dup(1),2,0,1
Row22 BYTE 1,2,0,24 dup(1),2,0,12 dup(1),2,0,34 dup(1),2,0,12 dup(1),2,0,24 dup(1),2,0,1
Row23 BYTE 1,118 dup(2),1
Row24 BYTE 1,2,0,24 dup(1),2,0,24 dup(1),14 dup(0),24 dup(1),2,0,24 dup(1),2,0,1
Row25 BYTE 1,2,0,1,22 dup(0),1,2,0,1,22 dup(0),1,2,0,10 dup(1),2,0,1,22 dup(0),1,2,0,1,22 dup(0),1,2,0,1
Row26 BYTE 1,2,0,24 dup(1),2,0,24 dup(1),2,0,10 dup(1),2,0,24 dup(1),2,0,24 dup(1),2,0,1
Row27 BYTE 1,54 dup(2),10 dup(1),54 dup(2),1
Row28 BYTE 120 dup(1)
RowCount BYTE 1

tempX BYTE ?
tempY BYTE ?
flag BYTE ?

xCursor BYTE 37
yCursor BYTE 12

xPos BYTE 20
yPos BYTE 28
Direction BYTE -1 ;Up:0 Down:1 Right:2 Left:3

xFoodPos BYTE ?
yFoodPos BYTE ?

xGhost1 BYTE 60
yGhost1 BYTE 15
Move1 BYTE 0 

xGhost2 BYTE 27
yGhost2 BYTE 15
Move2 BYTE 0 

xGhost3 BYTE 91
yGhost3 BYTE 15 
Move3 BYTE 1

xGhost4 BYTE 100
yGhost4 BYTE 28 
Move4 BYTE 2

xGhost5 BYTE 20
yGhost5 BYTE 2 
Move5 BYTE 2
xTarget BYTE ?
yTarget BYTE ?

inputChar BYTE ?
fTimer WORD 1
sTimer WORD 1
xSH1 BYTE ?
ySH1 BYTE ?
xSH2 BYTE ?
ySH2 BYTE ?

	filename BYTE "highscore.txt",0
	stringLength DWORD 0
	buffer BYTE BUFFER_SIZE DUP(?)
	fileHandle HANDLE ?
	bytesWritten DWORD ?
	str1 BYTE "Cannot create file ", 0
	spaceCh BYTE " ",0
	newLine BYTE 0Ah
	scStr BYTE 4 dup(0)
	count DD 0
	fmt db "%d",0

.code
main PROC
	;Display Startmenu
	mov dl,38
	mov dh,11
	call Gotoxy
	mWrite "***PACMAN***"
	mov dl,38
	mov dh,12
	call Gotoxy
	mov edx,OFFSET prompt1
	call WriteString
	;call crlf
	mov dl,38
	mov dh,13
	call Gotoxy
	mov edx,OFFSET prompt2
	call WriteString
	;call crlf
	mov dl,38
	mov dh,14
	call Gotoxy
	mov edx,OFFSET prompt4
	call WriteString
	;call crlf
	mov dl,38
	mov dh,15
	call Gotoxy
	mov edx,OFFSET prompt3
	call WriteString
	;call crlf
	mov dl,38
	mov dh,16
	call Gotoxy
	mWrite "Movement: WASD"
	mov dl,38
	mov dh,17
	call Gotoxy
	mWrite "Pause: P"
	mov dl,38
	mov dh,18
	call Gotoxy
	mWrite "Exit: X"
	
	call DrawCursor
	menu:
		call ReadChar
		mov inputChar,al

		cmp al,0Dh
		je action
		cmp inputChar,"w"
		je cursorUp
		cmp inputChar,"s"
		je cursorDown

		cursorUp:
			cmp yCursor,12
			je menu
			call UpdateCursor
			dec yCursor
			call DrawCursor
			jmp menu

		cursorDown:
			cmp yCursor,15
			je menu
			call UpdateCursor
			inc yCursor
			call DrawCursor
			jmp menu

		action:
			cmp yCursor,12
			je game
			cmp yCursor,14
			je level1
			cmp yCursor,15
			je endGame
		jmp menu

		level1:
			mov dl,xCursor
			mov dh,yCursor
			add dl,53
			call Gotoxy
			call Readint
			mov level,al
	jmp menu

	game:
	call clrscr
	mov eax,white (black * 16)
	call SetTextColor
	mWrite "Enter your name: "
	mov edx,OFFSET playerName
	mov ecx,250
	call ReadString
	mov stringLength, eax   ; counts chars entered

	call clrscr
	mov eax,white (black * 16)
	call SetTextColor
	;Display game grid
	;call GenRandomGrid
	call DrawGrid
	call DrawPlayer
	call Randomize
	cmp level,3
		jne gameLoop
		call AddShortcut
	gameLoop:
		mov eax, 50
		call delay
		;Colliding with a Ghost (GAME OVER)
		mov bl,xPos
		cmp bl,xGhost1
		jne notDead
		mov bl,yPos
		cmp bl,yGhost1
		jne notDead
		dec lives

		notDead:
		mov bl,xPos
		cmp bl,xGhost2
		jne notDead1
		mov bl,yPos
		cmp bl,yGhost2
		jne notDead1
		dec lives

		notDead1:
		mov bl,xPos
		cmp bl,xGhost3
		jne notDead2
		mov bl,yPos
		cmp bl,yGhost3
		jne notDead2
		dec lives

		notDead2:
		cmp level,2
		jl Alive
		mov bl,xPos
		cmp bl,xGhost4
		jne notDead3
		mov bl,yPos
		cmp bl,yGhost4
		jne notDead3
		dec lives

		notDead3:
		cmp level,3
		jl Alive
		mov bl,xPos
		cmp bl,xGhost5
		jne Alive
		mov bl,yPos
		cmp bl,yGhost5
		jne Alive
		dec lives

		Alive:

		cmp lives,0
		je exitGame

		call PointScoring

		cmp level,2
		jl go
		dec fTimer
		cmp fTimer,0
		jne go
		call AddFruit
		mov eax,250
		call RandomRange
		add eax,250
		mov fTimer,ax

		go:
		mov eax,white (black * 16)
		call SetTextColor
		; draw score:
		mov dl,0
		mov dh,0
		call Gotoxy
		mov edx,OFFSET strScore
		call WriteString
		mov ax,score
		call WriteDec

		mov dl,100
		mov dh,0
		call Gotoxy
		mWrite "Lives: "
		movzx eax,lives
		call WriteDec

		mov eax,white (black * 16)
		call SetTextColor

		call UpdateGhost
		call Ghost1Animate
		call DrawGhost

		call UpdateGhost2
		call Ghost2Animate
		call DrawGhost2

		call UpdateGhost3
		call Ghost3Animate
		call DrawGhost3
		
		cmp level,2
		jl moveOn
		call UpdateGhost4
		call Ghost4Animate
		call DrawGhost4

		cmp level,3
		jl moveOn
		call UpdateGhost5
		call Ghost5Animate
		call DrawGhost5

		moveOn:
		; get current postion of user
		mov al,xPos
		mov ah,yPos
		mov tempX,al
		mov tempY,ah

		; get user key input:
		call ReadKey
		mov inputChar,al

		; exit game if user types 'x':
		cmp inputChar,"x"
		je exitGame

		cmp inputChar,"w"
		je moveUp
		cmp inputChar,"s"
		je moveDown
		cmp inputChar,"a"
		je moveLeft
		cmp inputChar,"d"
		je moveRight

		cmp Direction,0
		je moveUp
		cmp Direction,1
		je moveDown
		cmp Direction,3
		je moveLeft
		cmp Direction,2
		je moveRight

		jmp gameLoop

		moveUp:
		mov Direction,0
		dec tempY
		call AccessGameGrid
		cmp flag,1
		je gameLoop
		call UpdatePlayer
		dec yPos
		call DrawPlayer
		jmp gameLoop

		moveDown:
		mov Direction,1
		inc tempY
		call AccessGameGrid
		cmp flag,1
		je gameLoop
		call UpdatePlayer
		inc yPos
		call DrawPlayer
		jmp gameLoop

		moveLeft:
		mov Direction,3
		dec tempX
		call AccessGameGrid
		cmp flag,1
		je gameLoop
		call UpdatePlayer
		dec xPos
		call DrawPlayer
		jmp gameLoop

		moveRight:
		mov Direction,2
		inc tempX
		call AccessGameGrid
		cmp flag,1
		je gameLoop
		call UpdatePlayer
		inc xPos
		call DrawPlayer
		jmp gameLoop
	jmp gameLoop

	exitGame:
	call clrscr
	mov eax,white (black * 16)
	call SetTextColor
	mov dl,58
	mov dh,14
	call Gotoxy
	mWrite "GAME OVER"
	mov dl,58
	mov dh,15
	call Gotoxy
	mWrite "SCORE: "
	movzx eax,score
	call WriteDec

	exitScreen:
	call ReadKey
	cmp al,"x"
	je endGame
	jmp exitScreen

	endGame:
	create_File:
	push 0
	push FILE_ATTRIBUTE_NORMAL
	push OPEN_ALWAYS
	push 0
	push 0
	push FILE_SHARE_WRITE
	push OFFSET filename
	call CreateFile
	mov fileHandle,eax

	;cmp eax,INVALID_HANDLE_VALUE
	;jne set_Pointer
	;mWrite "ERROR. Cannot create/open file."
	;call GetLastError
	;jmp exitFunc

	set_Pointer:
	push FILE_END
	push 0
	push 0
	push fileHandle
	call SetFilePointer

	write_File:
	push 0
	push 0
	push stringLength
	push OFFSET playerName
	push fileHandle
	call WriteFile

	push 0
	push 0
	push 1
	push OFFSET spaceCh
	push fileHandle
	call WriteFile

	push score                     
    push offset fmt                 
    push offset scStr        
    call wsprintf
	mov count,eax
	add esp, (3*4)                  

	push 0
	push 0
	push count
	push OFFSET scStr
	push fileHandle
	call WriteFile

	push 0
	push 0
	push 1
	push OFFSET newLine
	push fileHandle
	call WriteFile

	exit
main ENDP

AddFruit PROC
	start:
	mov eax,121
	call RandomRange
	mov dl,al
	
	mov eax,29
	call RandomRange
	mov dh,al

	mov tempX,dl
	mov tempY,dh
	call AccessGameGrid
	cmp flag,2
	jne start

	call Gotoxy
	mov eax,white (black*16)
	call SetTextColor
	mWrite "@"

	mov esi,OFFSET Row0
	movzx ecx,tempY
	dec ecx
		l1:
		mov ebx,ecx
		mov ecx,120
		l2:
			inc esi
		loop l2
		mov ecx,ebx
	loop l1
	l4:
	movzx ecx,tempX
	cmp ecx,0
	je l5
	l3:
		inc esi
	loop l3
	l5:
	mov al,3
	mov [esi],al
	ret
AddFruit ENDP

AddShortcut PROC
	start:
	call Randomize
	mov eax,120
	call RandomRange
	mov dl,al
	
	mov eax,15
	call RandomRange
	add al,14
	mov dh,al

	mov tempX,dl
	mov tempY,dh
	call AccessGameGrid
	cmp flag,2
	jne start

	mov xSH1,dl
	mov ySH1,dh

	call Gotoxy
	mov eax,white (black*16)
	call SetTextColor
	mWrite "<"

	mov esi,OFFSET Row0
	movzx ecx,tempY
	dec ecx
		l1:
		mov ebx,ecx
		mov ecx,120
		l2:
			inc esi
		loop l2
		mov ecx,ebx
	loop l1
	l4:
	movzx ecx,tempX
	cmp ecx,0
	je l5
	l3:
		inc esi
	loop l3
	l5:
	mov al,4
	mov [esi],al

	start1:
	call Randomize
	mov eax,120
	call RandomRange
	mov dl,al
	
	mov eax,15
	call RandomRange
	mov dh,al

	mov tempX,dl
	mov tempY,dh
	call AccessGameGrid
	cmp flag,1
	je start1

	mov xSH2,dl
	mov ySH2,dh

	call Gotoxy
	mov eax,white (black*16)
	call SetTextColor
	mWrite "<"

	mov esi,OFFSET Row0
	movzx ecx,tempY
	dec ecx
		l6:
		mov ebx,ecx
		mov ecx,120
		l7:
			inc esi
		loop l7
		mov ecx,ebx
	loop l6
	l9:
	movzx ecx,tempX
	cmp ecx,0
	je l10
	l8:
		inc esi
	loop l8
	l10:
	mov al,4
	mov [esi],al

	ret
AddShortcut ENDp

GenRandomGrid PROC
	call Randomize
	mov ecx,16
	cmp level,1
	je lvl1
	cmp level,2
	je lvl2
	cmp level,3
	je lvl3

	lvl1:
	jmp process

	lvl2:
	mov al,16
	mul level
	movzx ecx,al 
	jmp process

	lvl3:
	mov al,16
	mul level
	movzx ecx,al
	jmp process

	process:

	vertical:
		mov eax,110
		call RandomRange
		add eax,5
		mov tempC,eax
		mov eax,2
		call RandomRange
		cmp eax,0
		je top
		cmp eax,1
		je bottom
		top:
			mov esi,OFFSET Row1
			add esi,tempC
			mov eax,5
			call RandomRange
			add eax,10
			mov tempC,ecx
			mov ecx,eax
			uL:
				mov al,1
				mov [esi],al
				add esi,120
			loop uL
			mov ecx,tempC
			jmp continue
		bottom:
			mov esi,OFFSET Row28
			add esi,tempC
			mov eax,5
			call RandomRange
			add eax,10
			mov tempC,ecx
			mov ecx,eax
			gL:
				mov al,1
				mov [esi],al
				sub esi,120
			loop gL
			mov ecx,tempC
			
	continue:
		cmp ecx,0
		je exitFunc
		dec ecx
	jmp process

	exitFunc:
	ret
GenRandomGrid ENDP

DrawGrid PROC
	mov esi,OFFSET Row0
	mov ecx,29
	Row:
		mov dl,0
		mov dh,RowCount
		call Gotoxy
		mov ebx,ecx
		mov ecx,120
		Col:
			mov eax, white + (white*16)
			call SetTextColor
			mov al,[esi]
			cmp al,1
			jne l1
			mov al,'*'
			call WriteChar
			l1:	
				cmp al,2
				jne l2
				mov eax, white + (black*16)
				call SetTextColor
				mov al,'.'
				call WriteChar
			l2:
				cmp al,0
				jne l3
				mov eax, white + (black*16)
				call SetTextColor
				mov al,' '
				call WriteChar
			l3:
				inc esi
		loop Col
		mov eax, white + (black*16)
		call SetTextColor
		mov ecx,ebx
		inc RowCount
	loop Row
	exitFunc:
	ret
DrawGrid ENDP

AccessGameGrid PROC
	mov esi,OFFSET Row0
	movzx ecx,tempY
	dec ecx
	cmp ecx,0
	je l4
	l1:
		mov ebx,ecx
		mov ecx,120
		l2:
			inc esi
		loop l2
		mov ecx,ebx
	loop l1
	l4:
	movzx ecx,tempX
	cmp ecx,0
	je l5
	l3:
		inc esi
	loop l3
	l5:
	mov al,[esi]
	mov flag,al
	ret
AccessGameGrid ENDP

UpdateGameGrid PROC
	mov esi,OFFSET Row0
	movzx ecx,tempY
	dec ecx
	cmp ecx,0
	je l4
	l1:
		mov ebx,ecx
		mov ecx,120
		l2:
			inc esi
		loop l2
		mov ecx,ebx
	loop l1
	l4:
	movzx ecx,tempX
	cmp ecx,0
	je l5
	l3:
		inc esi
	loop l3
	l5:
	mov al,0
	mov [esi],al
	ret
UpdateGameGrid ENDP

DrawCursor PROC
	mov eax,white (black*16)
	call SetTextColor
	mov dl,xCursor
	mov dh,yCursor
	call Gotoxy
	mov al,">"
	call WriteChar
	ret
DrawCursor ENDP

UpdateCursor PROC
	mov dl,xCursor
	mov dh,yCursor
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al," "
	call WriteChar
	ret
UpdateCursor ENDP

DrawPlayer PROC
	; draw player at (xPos,yPos):
	mov eax,yellow (yellow*16)
	call SetTextColor
	mov dl,xPos
	mov dh,yPos
	call Gotoxy
	mov al,"X"
	call WriteChar
	ret
DrawPlayer ENDP

UpdatePlayer PROC
	mov dl,xPos
	mov dh,yPos
	mov tempX,dl
	mov tempY,dh
	call AccessGameGrid
	cmp flag,4
	jne space
		call Gotoxy
		mov eax,white (black * 16)
		call SetTextColor
		mov al,"<"
		call WriteChar
		ret
	space:
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al," "
	call WriteChar
	ret
UpdatePlayer ENDP

PointScoring PROC
	mov al,xPos
	mov ah,yPos
	mov tempX,al
	mov tempY,ah
	call AccessGameGrid
	cmp flag,2
	jne fruit
		call UpdateGameGrid
		inc score
		jmp exitFunc
	fruit:
		cmp flag,3
	jne wormhole
		call UpdateGameGrid
		add score,10
		jmp exitFunc
	wormhole:
		cmp flag,4
		jne exitFunc
		cmp al,15
		jg two
			mov al,xSH1
			mov ah,ySH1
			mov xPos,al
			mov yPos,ah
			jmp exitFunc
		two:
		mov al,xSH2
		mov ah,ySH2
		mov xPos,al
		mov yPos,ah
	exitFunc:
	ret
PointScoring ENDP

DrawGhost PROC
	mov eax,red (red*16)
	call SetTextColor
	mov dl,xGhost1
	mov dh,yghost1
	call Gotoxy
	mov al,"X"
	call WriteChar
	ret
DrawGhost ENDP

UpdateGhost PROC
	mov dl,xGhost1
	mov dh,yGhost1
	mov tempX,dl
	mov tempy,dh
	call AccessGameGrid

	cmp flag,0
	je space
	cmp flag,3
	je fruit
	cmp flag,4
	je wormhole
	mov dl,xGhost1
	mov dh,yGhost1
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"."
	call WriteChar
	ret

	fruit:
	mov dl,xGhost1
	mov dh,yGhost1
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"@"
	call WriteChar
	ret

	wormhole:
	mov dl,xGhost1
	mov dh,yGhost1
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"<"
	call WriteChar
	ret

	space:
	mov dl,xGhost1
	mov dh,yGhost1
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al," "
	call WriteChar
	ret
UpdateGhost ENDP

Ghost1Animate PROC
	mov dl,xGhost1
	mov dh,yGhost1
	mov tempX,dl
	mov tempY,dh

	cmp dl,xPos
	je chgDV
	cmp dh,yPos
	je chgDH
	jmp process

	chgDV:
	cmp dh,yPos
	jl down
	mov Move1,0
	jmp process
	down:
	mov Move1,1
	jmp process

	chgDH:
	cmp dl,xPos
	jl right
	mov Move1,3
	jmp process
	right:
	mov Move1,2


	process:
	mov dl,xGhost1
	mov dh,yGhost1
	mov tempX,dl
	mov tempY,dh

	cmp Move1,0
	je checkU
	cmp Move1,1
	je checkD
	cmp Move1,2
	je checkR
	cmp Move1,3
	je checkL


	checkU:
		dec tempY
		call AccessGameGrid
		cmp flag,1
		jne U
		;mov Move1,2
		jmp RandomH
		U:
		dec yGhost1
		jmp moveOn

	checkD:
		inc tempY
		call AccessGameGrid
		cmp flag,1
		jne D
		;mov Move1,3
		jmp RandomH
		D:
		inc yGhost1
		jmp moveOn

	checkR:
		inc tempX
		call AccessGameGrid
		cmp flag,1
		jne R
		;mov Move1,0
		jmp RandomV
		R:
		inc xGhost1
		jmp moveOn

	checkL:
		dec tempX
		call AccessGameGrid
		cmp flag,1
		jne L
		;mov Move1,1
		jmp RandomV
		L:
		dec xGhost1
		jmp moveOn

	RandomH:
		mov eax,2
		call RandomRange
		add eax,2
		mov Move1,al
		jmp process

	RandomV:
		mov eax,2
		call RandomRange
		mov Move1,al
		jmp process

	moveOn:
	ret
Ghost1Animate ENDP

DrawGhost2 PROC
	mov eax,blue (blue*16)
	call SetTextColor
	mov dl,xGhost2
	mov dh,yghost2
	call Gotoxy
	mov al,"X"
	call WriteChar
	ret
DrawGhost2 ENDP

UpdateGhost2 PROC
	mov dl,xGhost2
	mov dh,yGhost2
	mov tempX,dl
	mov tempy,dh
	call AccessGameGrid

	cmp flag,0
	je space
	cmp flag,3
	je fruit
	cmp flag,4
	je wormhole
	mov dl,xGhost2
	mov dh,yGhost2
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"."
	call WriteChar
	ret

	fruit:
	mov dl,xGhost2
	mov dh,yGhost2
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"@"
	call WriteChar
	ret

	wormhole:
	mov dl,xGhost2
	mov dh,yGhost2
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"<"
	call WriteChar
	ret

	space:
	mov dl,xGhost2
	mov dh,yGhost2
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al," "
	call WriteChar
	ret
UpdateGhost2 ENDP

Ghost2Animate PROC
	mov dl,xGhost2
	mov dh,yGhost2
	mov tempX,dl
	mov tempY,dh

	cmp Move2,0
	je checkU
	cmp Move2,1
	je checkD
	checkU:
		dec tempY
		call AccessGameGrid
		cmp flag,1
		jne U
		mov Move2,1
		jmp moveOn
		U:
		dec yGhost2
		jmp moveOn

	checkD:
		inc tempY
		call AccessGameGrid
		cmp flag,1
		jne D
		mov Move2,0
		jmp moveOn
		D:
		inc yGhost2
		jmp moveOn

	moveOn:
	ret
Ghost2Animate ENDP

DrawGhost3 PROC
	mov eax,green (green*16)
	call SetTextColor
	mov dl,xGhost3
	mov dh,yghost3
	call Gotoxy
	mov al,"X"
	call WriteChar
	ret
DrawGhost3 ENDP

UpdateGhost3 PROC
	mov dl,xGhost3
	mov dh,yGhost3
	mov tempX,dl
	mov tempy,dh
	call AccessGameGrid

	cmp flag,0
	je space
	cmp flag,3
	je fruit
	cmp flag,4
	je wormhole
	mov dl,xGhost3
	mov dh,yGhost3
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"."
	call WriteChar
	ret

	fruit:
	mov dl,xGhost3
	mov dh,yGhost3
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"@"
	call WriteChar
	ret

	wormhole:
	mov dl,xGhost3
	mov dh,yGhost3
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"<"
	call WriteChar
	ret
	space:
	mov dl,xGhost3
	mov dh,yGhost3
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al," "
	call WriteChar
	ret
UpdateGhost3 ENDP

Ghost3Animate PROC
	mov dl,xGhost3
	mov dh,yGhost3
	mov tempX,dl
	mov tempY,dh

	cmp Move3,0
	je checkU
	cmp Move3,1
	je checkD
	checkU:
		dec tempY
		call AccessGameGrid
		cmp flag,1
		jne U
		mov Move3,1
		jmp moveOn
		U:
		dec yGhost3
		jmp moveOn

	checkD:
		inc tempY
		call AccessGameGrid
		cmp flag,1
		jne D
		mov Move3,0
		jmp moveOn
		D:
		inc yGhost3
		jmp moveOn

	moveOn:
	ret
Ghost3Animate ENDP

DrawGhost4 PROC
	mov eax,cyan (cyan*16)
	call SetTextColor
	mov dl,xGhost4
	mov dh,yghost4
	call Gotoxy
	mov al,"X"
	call WriteChar
	ret
DrawGhost4 ENDP

UpdateGhost4 PROC
	mov dl,xGhost4
	mov dh,yGhost4
	mov tempX,dl
	mov tempy,dh
	call AccessGameGrid

	cmp flag,0
	je space
	cmp flag,3
	je fruit
	cmp flag,4
	je wormhole
	mov dl,xGhost4
	mov dh,yGhost4
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"."
	call WriteChar
	ret

	fruit:
	mov dl,xGhost4
	mov dh,yGhost4
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"@"
	call WriteChar
	ret

	wormhole:
	mov dl,xGhost4
	mov dh,yGhost4
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"<"
	call WriteChar
	ret

	space:
	mov dl,xGhost4
	mov dh,yGhost4
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al," "
	call WriteChar
	ret
UpdateGhost4 ENDP

Ghost4Animate PROC
	mov dl,xGhost4
	mov dh,yGhost4
	mov tempX,dl
	mov tempY,dh

	cmp dl,xPos
	je chgDV
	cmp dh,yPos
	je chgDH
	jmp process

	chgDV:
	cmp dh,yPos
	jl down
	mov Move4,0
	jmp process
	down:
	mov Move4,1
	jmp process

	chgDH:
	cmp dl,xPos
	jl right
	mov Move4,3
	jmp process
	right:
	mov Move4,2


	process:
	mov dl,xGhost4
	mov dh,yGhost4
	mov tempX,dl
	mov tempY,dh

	cmp Move4,0
	je checkU
	cmp Move4,1
	je checkD
	cmp Move4,2
	je checkR
	cmp Move4,3
	je checkL


	checkU:
		dec tempY
		call AccessGameGrid
		cmp flag,1
		jne U
		;mov Move4,1
		jmp RandomH
		U:
		dec yGhost4
		jmp moveOn

	checkD:
		inc tempY
		call AccessGameGrid
		cmp flag,1
		jne D
		;mov Move4,0
		jmp RandomH
		D:
		inc yGhost4
		jmp moveOn

	checkR:
		inc tempX
		call AccessGameGrid
		cmp flag,1
		jne R
		;mov Move4,3
		jmp RandomV
		R:
		inc xGhost4
		jmp moveOn

	checkL:
		dec tempX
		call AccessGameGrid
		cmp flag,1
		jne L
		;mov Move4,2
		jmp RandomV
		L:
		dec xGhost4
		jmp moveOn

	RandomH:
		mov eax,2
		call RandomRange
		add eax,2
		mov Move4,al
		jmp process

	RandomV:
		mov eax,2
		call RandomRange
		mov Move4,al
		jmp process

	moveOn:
	ret
Ghost4Animate ENDP

DrawGhost5 PROC
	mov eax,gray (gray*16)
	call SetTextColor
	mov dl,xGhost5
	mov dh,yghost5
	call Gotoxy
	mov al,"X"
	call WriteChar
	ret
DrawGhost5 ENDP

UpdateGhost5 PROC
	mov dl,xGhost5
	mov dh,yGhost5
	mov tempX,dl
	mov tempy,dh
	call AccessGameGrid

	cmp flag,0
	je space
	cmp flag,3
	je fruit
	cmp flag,4
	je wormhole
	mov dl,xGhost5
	mov dh,yGhost5
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"."
	call WriteChar
	ret

	fruit:
	mov dl,xGhost5
	mov dh,yGhost5
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"@"
	call WriteChar
	ret

	wormhole:
	mov dl,xGhost5
	mov dh,yGhost5
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al,"<"
	call WriteChar
	ret

	space:
	mov dl,xGhost5
	mov dh,yGhost5
	call Gotoxy
	mov eax,white (black * 16)
	call SetTextColor
	mov al," "
	call WriteChar
	ret
UpdateGhost5 ENDP

Ghost5Animate PROC
	mov dl,xPos
	mov dh,yPos
	mov xTarget,dl
	mov yTarget,dh

	cmp Direction,0
	je Up
	cmp Direction,1
	je Down
	cmp Direction,2
	je Right
	cmp Direction,3
	je Left
	
	cmp Move5,0
	je mUp
	cmp Move5,1
	je mDown
	cmp Move5,2
	je mRight
	cmp Move5,3
	je mLeft

	Up:
		sub yTarget,3
		jmp process

	Down:
		add yTarget,3
		jmp process

	Right:
		add xTarget,3
		jmp process
	
	Left:
		sub xTarget,3
		jmp process

	process:
		mov dl,xGhost5
		mov dh,yGhost5
		mov tempX,dl
		mov tempY,dh
		
		LR:
		cmp dl,xTarget
		jg mLeft
		jl mRight

		UD:
		cmp dh,yTarget
		jg mUp
		jl mDown

		mUp:
		dec tempY
		call AccessGameGrid
		cmp flag,1
		jne U
		jmp Random
		U:
		dec yGhost5
		jmp moveOn

		mDown:
		inc tempY
		call AccessGameGrid
		cmp flag,1
		jne D
		jmp Random
		D:
		inc yGhost5
		jmp moveOn

		mRight:
		inc tempX
		call AccessGameGrid
		cmp flag,1
		jne R
		dec tempX
		jmp UD
		R:
		inc xGhost5
		jmp moveOn

		mLeft:
		dec tempX
		call AccessGameGrid
		cmp flag,1
		jne L
		inc tempX
		jmp UD
		L:
		dec xGhost5
		jmp moveOn
			
	Random:

	moveOn:
	ret
Ghost5Animate ENDP
END main
