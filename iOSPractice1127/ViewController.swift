//
//  ViewController.swift
//  iOSPractice1127
//
//  Created by 施昶澤 on 2026/11/27.
//

import UIKit

// MARK: - 01 Swift 核心語言（L3）
// Model：購物車商品

struct CartItem {
    let price: Int
    let quantity: Int
}

// MARK: - 錯誤類型

enum CartError: Error, Equatable {
    case invalidPrice
    case invalidQuantity
    case overflow
}

// MARK: - 商業邏輯
// 正常計算、錯誤輸入、整數溢位防護

struct CartCalculator {

    func total(_ items: [CartItem]) throws -> Int {

        var sum = 0

        for item in items {

            guard item.price >= 0 else {
                throw CartError.invalidPrice
            }

            guard item.quantity > 0 else {
                throw CartError.invalidQuantity
            }

            let (subtotal, multiplyOverflow) =
                item.price.multipliedReportingOverflow(
                    by: item.quantity
                )

            guard !multiplyOverflow else {
                throw CartError.overflow
            }

            let (newTotal, addOverflow) =
                sum.addingReportingOverflow(subtotal)

            guard !addOverflow else {
                throw CartError.overflow
            }

            sum = newTotal
        }

        return sum
    }
}

// MARK: - UIKit 介面

final class ViewController: UIViewController {

    private let calculator = CartCalculator()
    private let resultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        let titleLabel = UILabel()
        titleLabel.text = "01 Swift 核心語言｜L3"
        titleLabel.textAlignment = .center
        titleLabel.font = .boldSystemFont(ofSize: 22)

        let descriptionLabel = UILabel()
        descriptionLabel.text =
            "商品A：100元 × 2\n商品B：50元 × 3"
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textAlignment = .center

        resultLabel.text = "尚未計算"
        resultLabel.textAlignment = .center
        resultLabel.font = .boldSystemFont(ofSize: 20)
        resultLabel.numberOfLines = 0
        resultLabel.accessibilityIdentifier =
            "totalResultLabel"

        let calculateButton = UIButton(type: .system)
        calculateButton.setTitle(
            "計算總金額",
            for: .normal
        )

        calculateButton.accessibilityIdentifier =
            "calculateButton"

        calculateButton.addTarget(
            self,
            action: #selector(calculateTotal),
            for: .touchUpInside
        )

        let errorButton = UIButton(type: .system)
        errorButton.setTitle(
            "測試錯誤價格",
            for: .normal
        )

        errorButton.accessibilityIdentifier =
            "errorButton"

        errorButton.addTarget(
            self,
            action: #selector(calculateInvalidPrice),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            descriptionLabel,
            resultLabel,
            calculateButton,
            errorButton
        ])

        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.centerYAnchor
            ),
            stack.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 20
            ),
            stack.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -20
            )
        ])
    }
    
    // ==========================================
        // 新增 7 項獨立實戰力畫面
        // 放在 viewDidLoad() 結束大括號的後面
        // ==========================================
        private var hasShownIndependent = false

        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)

            guard !hasShownIndependent else { return }
            hasShownIndependent = true

            let vc = IndependentMenuViewController()
            vc.modalPresentationStyle = .pageSheet
            present(vc, animated: true)
        }

    // MARK: - 正常計算

    @objc private func calculateTotal() {

        let items = [
            CartItem(price: 100, quantity: 2),
            CartItem(price: 50, quantity: 3)
        ]

        do {
            let amount = try calculator.total(items)

            resultLabel.text = "總金額：\(amount) 元"

            print("01 Swift 正常計算：\(amount) 元")

        } catch {
            resultLabel.text = "計算失敗：\(error)"
        }
    }

    // MARK: - 錯誤價格防護

    @objc private func calculateInvalidPrice() {

        do {
            _ = try calculator.total([
                CartItem(price: -100, quantity: 2)
            ])

            resultLabel.text = "錯誤：未拒絕無效價格"

        } catch CartError.invalidPrice {

            resultLabel.text = "錯誤：價格不能小於 0"

            print("01 Swift 錯誤價格防護：成功")

        } catch {
            resultLabel.text = "其他錯誤：\(error)"
        }
    }
}
