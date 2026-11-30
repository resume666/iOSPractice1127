//
//  iOSPractice1127Tests.swift
//  iOSPractice1127Tests
//
//  Created by 施昶澤 on 2026/11/27.
//

import XCTest
@testable import iOSPractice1127

final class iOSPractice1127Tests: XCTestCase {

    let calculator = CartCalculator()

    // MARK: - 測試01：正常金額

    func testNormalTotal() throws {

        let items = [
            CartItem(price: 100, quantity: 2),
            CartItem(price: 50, quantity: 3)
        ]

        XCTAssertEqual(
            try calculator.total(items),
            350
        )
    }

    // MARK: - 測試02：需求變更，商品數量增加

    func testChangedQuantity() throws {

        let items = [
            CartItem(price: 100, quantity: 3),
            CartItem(price: 50, quantity: 3)
        ]

        XCTAssertEqual(
            try calculator.total(items),
            450
        )
    }

    // MARK: - 測試03：拒絕負數價格

    func testInvalidPrice() {

        XCTAssertThrowsError(
            try calculator.total([
                CartItem(price: -100, quantity: 2)
            ])
        ) { error in

            XCTAssertEqual(
                error as? CartError,
                .invalidPrice
            )
        }
    }

    // MARK: - 測試04：拒絕數量0

    func testInvalidQuantity() {

        XCTAssertThrowsError(
            try calculator.total([
                CartItem(price: 100, quantity: 0)
            ])
        ) { error in

            XCTAssertEqual(
                error as? CartError,
                .invalidQuantity
            )
        }
    }

    // MARK: - 測試05：乘法溢位

    func testMultiplyOverflow() {

        XCTAssertThrowsError(
            try calculator.total([
                CartItem(price: Int.max, quantity: 2)
            ])
        ) { error in

            XCTAssertEqual(
                error as? CartError,
                .overflow
            )
        }
    }

    // MARK: - 測試06：加法溢位

    func testAddOverflow() {

        XCTAssertThrowsError(
            try calculator.total([
                CartItem(price: Int.max, quantity: 1),
                CartItem(price: 1, quantity: 1)
            ])
        ) { error in

            XCTAssertEqual(
                error as? CartError,
                .overflow
            )
        }
    }

    // MARK: - 測試07：價格0允許計算

    func testZeroPrice() throws {

        XCTAssertEqual(
            try calculator.total([
                CartItem(price: 0, quantity: 1)
            ]),
            0
        )
    }

    // MARK: - 測試08：空購物車

    func testEmptyCart() throws {

        XCTAssertEqual(
            try calculator.total([]),
            0
        )
    }
}
