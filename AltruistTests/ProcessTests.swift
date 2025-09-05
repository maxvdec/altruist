//
//  ProcessTests.swift
//  AltruistTests
//
//  Created by Max Van den Eynde on 5/9/25.
//

@testable import Altruist
import Testing
import Foundation

struct ProcessTests {
    @Test func basicProcessFlow() async throws {
        let yes = Application()
        try yes.run(executablePath: "/usr/bin/yes")
        sleep(1)
        yes.pause()
        yes.terminate()
    }
}
