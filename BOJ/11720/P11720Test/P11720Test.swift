//
//  P11720Test.swift
//  P11720Test
//
//  Created by 김호성 on 2025.12.31.
//

import XCTest
import XCTestIOKit
@testable import P11720

final class P11720Test: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    func testExample1() throws {
        measure(metrics: [
            XCTClockMetric(),
            XCTMemoryMetric(),
            XCTCPUMetric(),
        ]) {
            assertIO(input: "1\n1\n", expected: "1", target: main)
        }
    }
    
    func testExample2() throws {
        measure(metrics: [
            XCTClockMetric(),
            XCTMemoryMetric(),
            XCTCPUMetric(),
        ]) {
            assertIO(input: "5\n54321\n", expected: "15", target: main)
        }
    }
    
    func testExample3() throws {
        measure(metrics: [
            XCTClockMetric(),
            XCTMemoryMetric(),
            XCTCPUMetric(),
        ]) {
            assertIO(input: "25\n7000000000000000000000000\n", expected: "7", target: main)
        }
    }
    
    func testExample4() throws {
        measure(metrics: [
            XCTClockMetric(),
            XCTMemoryMetric(),
            XCTCPUMetric(),
        ]) {
            assertIO(input: "11\n10987654321\n", expected: "46", target: main)
        }
    }
}
