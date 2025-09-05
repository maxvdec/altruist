//
//  Process.swift
//  Altruist
//
//  Created by Max Van den Eynde on 5/9/25.
//

import Darwin
import Foundation

public enum ApplicationError: Error {
    case notStarted
    case notTerminated
}

public class Application {
    private var proc: Process = .init()
    var executablePath: String = ""
    var startingArgs: [String] = []
    private var started: Bool = false
    private var terminated: Bool = false
    var processId: Int32 {
        get throws {
            if started { return proc.processIdentifier } else { throw ApplicationError.notStarted }
        }
    }
    var terminationCode: Int32 {
        get throws {
            if terminated { return proc.terminationStatus } else { throw ApplicationError.notTerminated }
        }
    }
    var terminationReason: Process.TerminationReason {
        get throws {
            if terminated { return proc.terminationReason } else { throw ApplicationError.notTerminated }
        }
    }

    public func run(executablePath: String, args: [String] = []) throws {
        started = true
        self.executablePath = executablePath
        startingArgs = args
        proc.executableURL = URL(fileURLWithPath: executablePath)
        proc.arguments = args
        try proc.run()
    }
    
    public func pause() {
        if !started {
            return
        }
        kill(try! self.processId, SIGSTOP)
    }
    
    public func resume() {
        if !started {
            return
        }
        kill(try! self.processId, SIGCONT)
    }
    
    public func terminate() {
        if !started {
            return
        }
        proc.terminate()
        proc.waitUntilExit()
        terminated = true
    }
}
