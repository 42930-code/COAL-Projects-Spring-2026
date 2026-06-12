# Cyclic Redundancy Check (CRC) Error Detection Simulator

**Student Name:** : M Bazil Waheed (42930)
 Zuriat Mehdi (42916)
 Rabiha Amir (42953)

**Section:** BSCS-4A

## Project Description
This project is a low-level simulator that demonstrates the execution of a **Cyclic Redundancy Check (CRC)** binary error-detection pipeline. Operating inside a 32-bit flat memory model, the application replaces abstract high-level functions with hardware-oriented bitwise shifts and conditional manipulation arrays to show how real communication protocols evaluate message blocks for transmission noise.

## Tools Used
- **Programming Language:** x86 Assembly Language (Intel Syntax)
- [cite_start]**Assembler:** Microsoft Macro Assembler (MASM 6.15) [cite: 17]
- [cite_start]**Linker:** Microsoft Incremental Linker (32-bit Protected Mode) [cite: 20]
- **Development Environment:** Visual Studio Code with integrated terminal

## Project Overview

### What does it do?
The application prompts a user to supply a binary data stream and a polynomial generator string via the console interface. It runs a zero-padding expansion routine based on the divisor matrix length and applies Modulo-2 binary division loops to isolate the remainder bits. This remainder functions as an error-checking checksum that validates data frames across digital communication layers.

### How does it work at hardware level?
The logic processes the input elements as sequential byte arrays inside physical memory buffers, managing operations via low-level CPU registers:
- **`ESI` Register:** Acts as the base index tracker pointing to the current active position within the global text data bitstream.
- **`EDI` Register:** Maintained as an offset pointer to loop accurately across individual characters of the generator string.
- **`AL` Register:** Used as a high-speed execution workspace where byte values are pulled out of RAM to execute the hardware **`xor`** instruction. 
- **ASCII Alignment:** Rather than relying on heavy arithmetic divisions, a nested conditional branch checks the leading byte tracking position. If a `'1'` is matched, a fast bitwise bit flip occurs; the result is realigned to standard ASCII characters by adding `'0'` and stored back into memory before the pointer increments.

## How to Run

### 1. Configure the Local Environment Paths
[cite_start]Open your `run.bat` initialization batch script file and ensure your university directory variables are pointed exactly to your nested toolchain folder structure[cite: 67, 78]:
```cmd
@echo off
set MASMDIR=C:\Program Files\MASM615\MASM615
set PATH=%MASMDIR%;%MASMDIR%\BIN;%PATH%
set INCLUDE=%MASMDIR%\INCLUDE
set LIB=%MASMDIR%\LIB