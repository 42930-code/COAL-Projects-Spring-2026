.686
.MODEL flat, stdcall
.STACK 4096
INCLUDE Irvine32.inc

.data
prompt1  BYTE "Enter data bits: ", 0
prompt2  BYTE "Enter generator bits: ", 0
resMsg   BYTE "CRC Remainder: ", 0

; Buffers to hold inputs as text strings
dataStr  BYTE 50 DUP(0)
genStr   BYTE 20 DUP(0)

dataLen  DWORD ?
genLen   DWORD ?

.code
main PROC

    ; 1. Get Data Input
    mov edx, OFFSET prompt1
    call WriteString
    mov edx, OFFSET dataStr
    mov ecx, 40
    call ReadString
    mov dataLen, eax         ; EAX contains the exact number of bits entered

    ; 2. Get Generator Input
    mov edx, OFFSET prompt2
    call WriteString
    mov edx, OFFSET genStr
    mov ecx, 20
    call ReadString
    mov genLen, eax          ; EAX contains generator length

    ; 3. Append (genLen - 1) Zeros to Data
    mov esi, dataLen
    mov ecx, genLen
    dec ecx                  ; Number of zeros needed

padZeros:
    mov dataStr[esi], '0'
    inc esi
    loop padZeros

    ; 4. CRC Division Loop
    mov esi, 0               ; ESI tracks our position in dataStr

outerLoop:
    ; Check if we have processed all original data bits
    cmp esi, dataLen
    jge printResult

    ; If current bit is '0', we just skip to the next bit
    cmp dataStr[esi], '0'
    je nextBit

    ; If current bit is '1', XOR with the generator
    mov edi, 0               ; EDI tracks our position in genStr

xorLoop:
    mov al, dataStr[esi + edi]
    xor al, genStr[edi]      ; XORing ASCII values works because '1'^'1'=0, '1'^'0'=1, etc.
    add al, '0'              ; Turn the raw 0 or 1 back into ASCII '0' or '1'
    mov dataStr[esi + edi], al
    
    inc edi
    cmp edi, genLen
    jl xorLoop

nextBit:
    inc esi
    jmp outerLoop

    ; 5. Print out the Remainder
printResult:
    mov edx, OFFSET resMsg
    call WriteString

    ; The remainder starts exactly where the original data ended
    mov esi, dataLen
    mov ecx, genLen
    dec ecx                  ; Remainder size is always genLen - 1

printLoop:
    mov al, dataStr[esi]
    call WriteChar
    inc esi
    loop printLoop

    call Crlf
    exit
main ENDP
END main