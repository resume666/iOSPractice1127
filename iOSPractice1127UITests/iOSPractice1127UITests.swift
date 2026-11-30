//
//  iOSPractice1127UITests.swift
//  iOSPractice1127UITests
//
//  Created by 施昶澤 on 2026/11/27.
//

import XCTest

final class iOSPractice1127UITests: XCTestCase {

    // MARK: - UI測試01：正常計算按鈕

    func testCalculateButton() {

        let app = XCUIApplication()
        app.launch()

        let result = app.staticTexts[
            "totalResultLabel"
        ]

        XCTAssertTrue(
            result.waitForExistence(timeout: 10)
        )

        XCTAssertEqual(
            result.label,
            "尚未計算"
        )

        let button = app.buttons[
            "calculateButton"
        ]

        XCTAssertTrue(button.exists)

        button.tap()

        XCTAssertEqual(
            result.label,
            "總金額：350 元"
        )
    }

    // MARK: - UI測試02：錯誤價格提示

    func testInvalidPriceButton() {

        let app = XCUIApplication()
        app.launch()

        let button = app.buttons[
            "errorButton"
        ]

        XCTAssertTrue(
            button.waitForExistence(timeout: 10)
        )

        button.tap()

        let result = app.staticTexts[
            "totalResultLabel"
        ]

        XCTAssertEqual(
            result.label,
            "錯誤：價格不能小於 0"
        )
    }
}
