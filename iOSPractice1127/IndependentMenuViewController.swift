//
//  IndependentMenuViewController.swift
//  iOSPractice1127
//
//  Created by 施昶澤 on 2026/11/29.
//



import UIKit

// ==================================================
// 7 項獨立企業實戰力｜集中執行
//
// 06 Objective-C：Swift 呼叫 Objective-C
// 07 REST API：URLSession / JSON
// 11 MVVM：Repository / ViewModel
// 15 PR / Code Review：折扣邏輯示範
// 17 Debug / Crash：陣列越界防護
// 21 CI：GitHub Actions（另行驗收）
// 22 TestFlight：發布資訊檢查
//
// 本機執行結果：Simulator + Console
// ==================================================

// 第 11 項：MVVM 的 Model（資料模型）
private struct DemoProduct {
    let name: String
    let price: Int
    let quantity: Int
}

// 第 11 項：Repository（資料來源介面）
private protocol DemoProductRepository {
    func load() -> DemoProduct
}

// 第 11 項：Repository 實作
private struct DemoLocalRepository: DemoProductRepository {
    func load() -> DemoProduct {
        DemoProduct(name: "耳機", price: 450, quantity: 2)
    }
}

// 第 11 項：ViewModel（畫面資料邏輯）
private struct DemoProductViewModel {
    let repository: any DemoProductRepository

    func resultText() -> String {
        let product = repository.load()
        let total = product.price * product.quantity
        return "11 MVVM：\(product.name) × \(product.quantity) = \(total) 元"
    }
}

// ==================================================
// 主畫面：一次執行整合功能
// ==================================================
@MainActor
final class IndependentMenuViewController: UIViewController {

    private let resultView = UITextView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        // ① Simulator：顯示標題
        let title = UILabel()
        title.text = "7 項獨立實戰力整合"
        title.font = .boldSystemFont(ofSize: 22)
        title.textAlignment = .center

        // ② Simulator：建立一次執行按鈕
        let button = UIButton(type: .system)
        button.setTitle("一次執行整合項目", for: .normal)
        button.addTarget(
            self,
            action: #selector(runAllTapped),
            for: .touchUpInside
        )
        button.heightAnchor.constraint(
            equalToConstant: 48
        ).isActive = true

        // ③ Simulator：顯示執行結果，可上下捲動
        resultView.isEditable = false
        resultView.isScrollEnabled = true
        resultView.font = .systemFont(ofSize: 16)
        resultView.text = "尚未執行"
        resultView.accessibilityIdentifier = "independentResult"

        // ④ Auto Layout（自動版面配置）
        let stack = UIStackView(arrangedSubviews: [
            title, button, resultView
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 16
            ),
            stack.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 16
            ),
            stack.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -16
            ),
            stack.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -16
            )
        ])
    }

    // ==================================================
    // 一次集中執行六項本機功能
    // ==================================================
    @objc private func runAllTapped() {
        resultView.text = "正在執行..."

        Task { [weak self] in
            guard let self else { return }

            let r06 = self.run06()
            let r07 = await self.run07()
            let r11 = self.run11()
            let r15 = self.run15()
            let r17 = self.run17()
            let r22 = self.run22()

            let outputs = [
                r06,
                r07,
                r11,
                r15,
                r17,
                "21 CI：請至 GitHub Actions 驗收",
                r22,
                "15 PR：須另行完成 GitHub PR / Review",
                "22 TestFlight：須另行完成 Archive / 上傳"
            ]

            let text = outputs.joined(separator: "\n\n")

            // Simulator（模擬器）顯示
            self.resultView.text = text

            // Console（主控台）顯示
            print("=== 7 項獨立實戰力整合結果 ===")
            print(text)
        }
    }

    // ==================================================
    // 第 06 項：Objective-C 跨語言整合
    // 需要 OCPriceCalculator.h/.m 和 Bridging Header
    // 預期結果：350 元
    // ==================================================
    private func run06() -> String {
        let calculator = OCPriceCalculator()

        let a = calculator.calculate(price: 100, quantity: 2)
        let b = calculator.calculate(price: 50, quantity: 3)

        return "06 Objective-C：總金額 \(a + b) 元"
    }

    // ==================================================
    // 第 07 項：REST API / URLSession / Codable
    // 真正發送 HTTPS 請求
    // ==================================================
    private struct Todo: Decodable {
        let id: Int
        let title: String
        let completed: Bool
    }

    private func run07() async -> String {
        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/todos/1"
        ) else {
            return "07 REST API：網址無效"
        }

        do {
            let (data, response) = try await URLSession.shared.data(
                from: url
            )

            guard let http = response as? HTTPURLResponse else {
                return "07 REST API：沒有 HTTP 回應"
            }

            guard (200...299).contains(http.statusCode) else {
                return "07 REST API：HTTP \(http.statusCode)"
            }

            let todo = try JSONDecoder().decode(
                Todo.self,
                from: data
            )

            return """
            07 REST API
            HTTP：\(http.statusCode)
            ID：\(todo.id)
            標題：\(todo.title)
            完成：\(todo.completed)
            """

        } catch {
            return "07 REST API 失敗：\(error.localizedDescription)"
        }
    }

    // ==================================================
    // 第 11 項：MVVM / Repository
    // 預期結果：900 元
    // ==================================================
    private func run11() -> String {
        let viewModel = DemoProductViewModel(
            repository: DemoLocalRepository()
        )

        return viewModel.resultText()
    }

    // ==================================================
    // 第 15 項：PR / Code Review 的本機功能示範
    // 正式 GitHub PR / Review 另行驗收
    // ==================================================
    private enum DiscountError: Error {
        case invalid
    }

    private func amount(
        total: Int,
        discount: Int
    ) throws -> Int {
        guard total >= 0,
              discount >= 0,
              discount <= total else {
            throw DiscountError.invalid
        }

        return total - discount
    }

    private func run15() -> String {
        do {
            let normal = try amount(
                total: 500,
                discount: 50
            )

            var rejected = false

            do {
                _ = try amount(
                    total: 500,
                    discount: -10
                )
            } catch {
                rejected = true
            }

            return """
            15 Code Review 示範
            折扣後：\(normal) 元
            無效折扣拒絕：\(rejected)
            """

        } catch {
            return "15 執行失敗：\(error)"
        }
    }

    // ==================================================
    // 第 17 項：Debug / Crash 防護
    // 可在 guard 那行設定 Breakpoint
    // ==================================================
    private func run17() -> String {
        let products = ["商品A", "商品B"]
        let requestedIndex = 5

        guard products.indices.contains(requestedIndex) else {
            return """
            17 Debug / Crash
            索引：\(requestedIndex)
            越界已阻止，沒有閃退
            """
        }

        return "17 商品：\(products[requestedIndex])"
    }

    // ==================================================
    // 第 22 項：TestFlight 發布資訊檢查
    // Archive / 上傳仍須另行執行
    // ==================================================
    private func run22() -> String {
        let info = Bundle.main.infoDictionary ?? [:]

        let bundleID = Bundle.main.bundleIdentifier ?? "未設定"
        let version = info[
            "CFBundleShortVersionString"
        ] as? String ?? "未設定"

        let build = info[
            "CFBundleVersion"
        ] as? String ?? "未設定"

        return """
        22 TestFlight 準備
        Bundle ID：\(bundleID)
        Version：\(version)
        Build：\(build)
        """
    }
}
