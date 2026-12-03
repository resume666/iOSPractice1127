//
//  IndependentMenuViewController.swift
//  iOSPractice1127
//
//  Created by 施昶澤 on 2026/11/29.
//




//
//  IndependentMenuViewController.swift
//  iOSPractice1127
//
//  6 項獨立 Swift 企業實戰力｜V1 執行版
//
//  07 REST API / URLSession / Codable
//  11 MVVM / Repository
//  15 PR / Code Review 邏輯示範
//  17 Debug / Crash 防護
//  21 CI / GitHub Actions 邏輯示範
//  22 TestFlight / App Store 版本資訊
//
//  第一輪：執行功能、顯示 Simulator 與 Console 結果。
//  第二輪：正式測試、PR、CI、TestFlight 驗收。
//
//  本檔只有以上 6 項。
//  Objective-C 由 OCPriceCalculator.h / .m 獨立執行。
//

import UIKit


// =====================================================
// MARK: - 11 MVVM / Repository 資料模型
//
// 企業用途：
// 將 Model、Repository、ViewModel 分離，
// 避免將所有商業邏輯直接寫在 ViewController。
//
// 執行目標：耳機 450 元 × 2 = 900 元
// =====================================================

// Model：商品資料
private struct DemoProduct {
    let name: String
    let price: Int
    let quantity: Int
}

// Repository Protocol：定義取得商品的方法
private protocol DemoProductRepository {
    func load() -> DemoProduct
}

// Repository：本機資料來源
private struct DemoLocalRepository: DemoProductRepository {

    func load() -> DemoProduct {
        return DemoProduct(
            name: "耳機",
            price: 450,
            quantity: 2
        )
    }
}

// ViewModel：將資料轉換成畫面所需內容
private struct DemoProductViewModel {

    let repository: any DemoProductRepository

    func resultText() -> String {
        let product = repository.load()
        let total = product.price * product.quantity

        return """
        商品：\(product.name)
        單價：\(product.price) 元
        數量：\(product.quantity)
        總金額：\(total) 元
        """
    }
}


// =====================================================
// MARK: - 六項 Swift 整合執行畫面
//
// 使用 UIKit、UIStackView、Auto Layout。
//
// 按下按鈕後執行六項 Swift 功能，
// 並將結果顯示於 Simulator 和 Xcode Console。
// =====================================================

@MainActor
final class IndependentMenuViewController: UIViewController {

    private let resultView = UITextView()
    private let runButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    // MARK: - 建立 UIKit 畫面

    private func setupUI() {

        view.backgroundColor = .systemBackground

        // 畫面標題：明確標示只有六項
        let titleLabel = UILabel()
        titleLabel.text = "6 項獨立 Swift 企業實戰力"
        titleLabel.font = .boldSystemFont(ofSize: 22)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0

        // 集中執行按鈕
        runButton.setTitle(
            "一次執行 6 項 Swift 功能",
            for: .normal
        )

        runButton.accessibilityIdentifier =
            "runIndependentButton"

        runButton.addTarget(
            self,
            action: #selector(runAllTapped),
            for: .touchUpInside
        )

        runButton.heightAnchor.constraint(
            equalToConstant: 48
        ).isActive = true

        // 結果顯示區
        resultView.isEditable = false
        resultView.isScrollEnabled = true
        resultView.font = .systemFont(ofSize: 15)
        resultView.text = "六項 Swift 功能尚未執行"

        resultView.accessibilityIdentifier =
            "independentResult"

        // 垂直排列
        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            runButton,
            resultView
        ])

        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        // Auto Layout：適應不同 iPhone 畫面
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


    // =================================================
    // MARK: - 六項 Swift 集中執行入口
    //
    // 07：REST API
    // 11：MVVM
    // 15：Code Review 邏輯
    // 17：Crash 防護
    // 21：CI Gate 邏輯
    // 22：App 版本資訊
    //
    // 全部結果同時輸出到 Simulator 和 Console。
    // =================================================

    @objc private func runAllTapped() {

        // 避免連續點擊造成重複執行
        runButton.isEnabled = false
        resultView.text = "正在執行六項 Swift 功能..."

        Task { [weak self] in

            guard let self else { return }

            // 07：呼叫真實 API
            let result07 = await self.run07()

            // 其他五項：執行本機 Swift 程式
            let result11 = self.run11()
            let result15 = self.run15()
            let result17 = self.run17()
            let result21 = self.run21()
            let result22 = self.run22()

            // 只有六筆 Swift 結果
            let outputs = [
                result07,
                result11,
                result15,
                result17,
                result21,
                result22
            ]

            let finalText = outputs.joined(
                separator: "\n\n--------------------\n\n"
            )

            // Simulator 顯示
            self.resultView.text = finalText

            // Console 顯示
            print("""
            =====================================
            6 項獨立 Swift 企業實戰力 V1
            =====================================
            \(finalText)
            =====================================
            六項 Swift 執行輸出結束
            =====================================
            """)

            self.runButton.isEnabled = true
        }
    }


    // =================================================
    // MARK: - 07 REST API / URLSession / Codable
    //
    // 企業用途：
    // iOS App 與後端伺服器進行資料交換。
    //
    // 實際執行：
    // 1. 建立 HTTPS GET Request。
    // 2. 使用 URLSession 發送請求。
    // 3. 檢查 HTTP Status Code。
    // 4. 使用 Codable 解析 JSON。
    // 5. 顯示 API 回傳內容或錯誤。
    //
    // 網路成功時預期 HTTP 200。
    // =================================================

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
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            request.timeoutInterval = 10

            let (data, response) =
                try await URLSession.shared.data(for: request)

            guard let http = response as? HTTPURLResponse else {
                return "07 REST API：HTTP 回應無效"
            }

            guard (200...299).contains(http.statusCode) else {
                return """
                07 REST API / URLSession
                HTTP 請求失敗：\(http.statusCode)
                """
            }

            let todo = try JSONDecoder().decode(
                Todo.self,
                from: data
            )

            return """
            07 REST API / URLSession / Codable

            HTTP Status：\(http.statusCode)
            ID：\(todo.id)
            Title：\(todo.title)
            Completed：\(todo.completed)

            HTTPS 請求與 JSON 解碼成功
            """

        } catch {
            return """
            07 REST API / URLSession

            執行失敗
            原因：\(error.localizedDescription)
            """
        }
    }


    // =================================================
    // MARK: - 11 MVVM / Repository
    //
    // 企業用途：
    // Model、Repository、ViewModel 分層。
    //
    // 實際執行：
    // 1. Repository 提供商品資料。
    // 2. ViewModel 計算商品總額。
    // 3. 顯示商品資訊。
    //
    // 預期結果：900 元。
    // =================================================

    private func run11() -> String {

        let repository = DemoLocalRepository()

        let viewModel = DemoProductViewModel(
            repository: repository
        )

        return """
        11 MVVM / Repository

        \(viewModel.resultText())
        """
    }


    // =================================================
    // MARK: - 15 PR / Code Review 邏輯示範
    //
    // 企業用途：
    // 對購物車折扣邏輯進行輸入檢查。
    //
    // 實際執行：
    // 1. 正常折扣：500 - 50 = 450。
    // 2. 拒絕負數折扣。
    // 3. 拒絕大於總金額的折扣。
    //
    // 目前是本機商業邏輯示範。
    // 真正 GitHub PR / Code Review 留第二輪。
    // =================================================

    private enum DiscountError: Error {
        case invalidDiscount
    }

    private func calculateDiscount(
        total: Int,
        discount: Int
    ) throws -> Int {

        guard total >= 0,
              discount >= 0,
              discount <= total else {
            throw DiscountError.invalidDiscount
        }

        return total - discount
    }

    private func run15() -> String {

        do {
            // 正常折扣
            let normal = try calculateDiscount(
                total: 500,
                discount: 50
            )

            // 負數折扣應被拒絕
            var negativeRejected = false

            do {
                _ = try calculateDiscount(
                    total: 500,
                    discount: -10
                )
            } catch {
                negativeRejected = true
            }

            // 超額折扣應被拒絕
            var excessiveRejected = false

            do {
                _ = try calculateDiscount(
                    total: 500,
                    discount: 600
                )
            } catch {
                excessiveRejected = true
            }

            return """
            15 PR / Code Review 邏輯示範

            原始金額：500 元
            正常折扣：50 元
            折扣後：\(normal) 元

            負數折扣拒絕：\(negativeRejected)
            超額折扣拒絕：\(excessiveRejected)

            GitHub PR / Review：第二輪
            """

        } catch {
            return "15 折扣計算失敗：\(error)"
        }
    }


    // =================================================
    // MARK: - 17 Debug / Crash Prevention
    //
    // 企業用途：
    // 防止陣列索引越界造成 App 閃退。
    //
    // 實際執行：
    // 商品有兩筆，索引只有 0、1。
    // 故意請求索引 5。
    // 使用 indices.contains() 攔截。
    //
    // 預期結果：不執行越界存取。
    // 真正 Crash Log 分析留第二輪。
    // =================================================

    private func run17() -> String {

        let products = [
            "商品A",
            "商品B"
        ]

        let requestedIndex = 5

        guard products.indices.contains(requestedIndex) else {
            return """
            17 Debug / Crash Prevention

            商品數量：\(products.count)
            請求索引：\(requestedIndex)

            成功攔截不合法索引
            避免 Array Index Out of Range
            """
        }

        return """
        17 Debug / Crash Prevention

        商品：\(products[requestedIndex])
        """
    }


    // =================================================
    // MARK: - 21 CI / GitHub Actions 邏輯示範
    //
    // 企業用途：
    // 理解持續整合中的品質阻擋條件。
    //
    // 本機模擬兩種情況：
    // A. 全部通過，允許後續交付。
    // B. 任一項失敗，阻擋後續交付。
    //
    // 注意：這不是真正 GitHub Actions 結果。
    // 正式 CI Workflow 留第二輪。
    // =================================================

    private func run21() -> String {

        // 情境 A：三個檢查都通過
        let passedChecks = [
            true,
            true,
            true
        ]

        let canProceed = passedChecks.allSatisfy { $0 }

        // 情境 B：其中一個檢查失敗
        let failedChecks = [
            true,
            false,
            true
        ]

        let isBlocked = !failedChecks.allSatisfy { $0 }

        return """
        21 CI / GitHub Actions

        本機 CI Gate 邏輯模擬

        全部通過允許交付：\(canProceed)
        有檢查失敗就阻擋：\(isBlocked)

        GitHub Actions 正式執行：第二輪
        """
    }


    // =================================================
    // MARK: - 22 TestFlight / App Store 版本資訊
    //
    // 企業用途：
    // 取得 App 發布時使用的識別與版本資訊。
    //
    // 實際執行：
    // 1. 讀取 Bundle Identifier。
    // 2. 讀取 App Version。
    // 3. 讀取 Build Number。
    //
    // 正式 Archive / TestFlight 留第二輪。
    // =================================================

    private func run22() -> String {

        let bundleID =
            Bundle.main.bundleIdentifier ?? "未設定"

        let version =
            Bundle.main.object(
                forInfoDictionaryKey: "CFBundleShortVersionString"
            ) as? String ?? "未設定"

        let build =
            Bundle.main.object(
                forInfoDictionaryKey: "CFBundleVersion"
            ) as? String ?? "未設定"

        return """
        22 TestFlight / App Store

        Bundle ID：\(bundleID)
        Version：\(version)
        Build：\(build)

        App 發布資訊讀取完成
        Archive / TestFlight：第二輪
        """
    }
}
