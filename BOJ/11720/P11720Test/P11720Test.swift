//
//  P11720Test.swift
//  P11720Test
//
//  Created by 김호성 on 2025.12.31.
//

import XCTest
@testable import P11720

final class P11720Test: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    func testExample1() throws {
        let input: String = "1\n1\n"
        let output: String = "1"
        
        measure(metrics: [
            XCTClockMetric(),
            XCTMemoryMetric(),
            XCTCPUMetric(),
        ]) {
            let result: String? = runWithIO(input: input, block: {
                main()
            })
             
            XCTAssertEqual(result, output)
        }
    }
    
    func testExample2() throws {
        let input: String = "5\n54321\n"
        let output: String = "15"
        
        measure(metrics: [
            XCTClockMetric(),
            XCTMemoryMetric(),
            XCTCPUMetric(),
        ]) {
            let result: String? = runWithIO(input: input, block: {
                main()
            })
             
            XCTAssertEqual(result, output)
        }
    }
    
    func testExample3() throws {
        let input: String = "25\n7000000000000000000000000\n"
        let output: String = "7"
        
        measure(metrics: [
            XCTClockMetric(),
            XCTMemoryMetric(),
            XCTCPUMetric(),
        ]) {
            let result: String? = runWithIO(input: input, block: {
                main()
            })
             
            XCTAssertEqual(result, output)
        }
    }
    
    func testExample4() throws {
        let input: String = "11\n10987654321\n"
        let output: String = "46"
        
        measure(metrics: [
            XCTClockMetric(),
            XCTMemoryMetric(),
            XCTCPUMetric(),
        ]) {
            let result: String? = runWithIO(input: input, block: {
                main()
            })
             
            XCTAssertEqual(result, output)
        }
    }
}
