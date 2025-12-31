//
//  TestUtil.swift
//  BOJ
//
//  Created by 김호성 on 2025.12.31.
//

import Foundation

public func runWithIO(input: String, block: () -> Void) -> String? {
    let outputPipe = Pipe()
    let inputPipe = Pipe()
    
    let oldStdout = dup(STDOUT_FILENO)
    let oldStdin = dup(STDIN_FILENO)
    
    defer {
        fflush(stdout)
        dup2(oldStdout, STDOUT_FILENO)
        dup2(oldStdin, STDIN_FILENO)
        close(oldStdout)
        close(oldStdin)
    }
    
    dup2(outputPipe.fileHandleForWriting.fileDescriptor, STDOUT_FILENO)
    dup2(inputPipe.fileHandleForReading.fileDescriptor, STDIN_FILENO)
    
    if let inputData = input.data(using: .utf8) {
        inputPipe.fileHandleForWriting.write(inputData)
        inputPipe.fileHandleForWriting.closeFile()
    }
    
    block()
    
    fflush(stdout)
    outputPipe.fileHandleForWriting.closeFile()
    
    dup2(oldStdout, STDOUT_FILENO)
    dup2(oldStdin, STDIN_FILENO)
    
    let outputData = outputPipe.fileHandleForReading.readDataToEndOfFile()
    let outputString = String(data: outputData, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines)
    
    return outputString
}
