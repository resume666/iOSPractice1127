//
//  ViewController.swift
//  iOSPractice1127
//
//  Created by 施昶澤 on 2026/11/27.
//


//
// ViewController.swift
// iOSPractice1127
//
// 22 項企業高頻 iOS 實戰力｜V1 整合執行版
//
// 本檔負責：
// 01 Swift 核心語言
// 02 UIKit / Auto Layout
// 03 SwiftUI
// 04 UI / UX
// 05 App Lifecycle
// 08 JSON / Codable
// 09 API 錯誤處理 / Retry
// 10 Swift Concurrency
// 12 OOP / Protocol / DI
// 13 既有專案閱讀與維護
// 14 Git / Git Flow
// 16 Scrum / 團隊協作
// 18 Instruments / 效能量測前置
// 19 XCTest / Unit Test 前置
// 20 XCUITest 前置
// 23 SPM / CocoaPods / 第三方 SDK
// 24 Push Notification
// 25 App Security / Keychain
// 26 Core Data / SQLite
// 27 Tech Spec
// 28 AI Code Review 前置風險掃描
// 30 WebSocket / Socket 基礎
//
// 第 07、11、15、17、21、22 項：
// 放在 IndependentMenuViewController.swift。
//
// 第 06 項 Objective-C：
// 由 OCPriceCalculator.h / .m 獨立執行。
//
// 第一輪：程式執行、Simulator 與 Console 結果。
// 第二輪：正式測試、企業流程及工具驗收。
//
// 不使用 Objective-C Bridging Header.
//

import UIKit
import SwiftUI
import CoreData
import CryptoKit
import Security
import UserNotifications

#if canImport(Alamofire)
import Alamofire
#endif

#if canImport(SDWebImage)
import SDWebImage
#endif


// =====================================================
// MARK: - 01 Swift 核心語言（L3）
//
// 企業用途：
// 購物車金額計算、錯誤處理、整數溢位防護。
//
// 正常資料：100×2 + 50×3 = 350 元。
// 異常資料：負數價格、數量 0、整數溢位。
// =====================================================

// Model：商品
struct CartItem {
    let price: Int
    let quantity: Int
}

// 錯誤類型
enum CartError: Error, Equatable {
    case invalidPrice
    case invalidQuantity
    case overflow
}

// 商業邏輯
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


// =====================================================
// MARK: - 03 SwiftUI
//
// 企業用途：
// 在 UIKit 專案中整合 SwiftUI 畫面。
//
// 功能：
// 使用 @State 管理畫面狀態。
// 點擊 +1，數字增加。
// =====================================================

private struct VC22CounterView: View {

    @State private var count = 0

    var body: some View {

        HStack {

            Text("03 SwiftUI 次數：\(count)")

            Spacer()

            Button("+1") {
                count += 1
                print("03 SwiftUI @State：\(count)")
            }
            .accessibilityIdentifier("swiftUIPlus")
        }
        .padding(10)
    }
}


// =====================================================
// MARK: - 08 JSON / Codable
//
// 企業用途：
// 將 Swift Model 轉換成 JSON，並還原成 Model。
//
// 功能：
// JSONEncoder 編碼。
// JSONDecoder 解碼。
// 比較還原後的資料是否一致。
// =====================================================

private struct VC22Record: Codable, Equatable {

    let id: Int
    let title: String
    let completed: Bool
}


// =====================================================
// MARK: - 09 API 錯誤處理 / Retry
//
// 企業用途：
// 暫時性錯誤發生後，重新執行操作。
//
// 本輪情境：
// 第一次模擬暫時失敗。
// 第二次重試後成功回傳 42。
//
// 這是本機重試邏輯，不是假稱 HTTP 伺服器故障。
// =====================================================

private enum VC22TemporaryError: Error {
    case temporary
}

private func vc22Retry<T>(
    maxAttempts: Int,
    operation: () async throws -> T
) async throws -> T {

    precondition(maxAttempts > 0)

    for attempt in 1...maxAttempts {

        do {
            return try await operation()
        } catch {

            guard attempt < maxAttempts else {
                throw error
            }

            try await Task.sleep(
                nanoseconds: 150_000_000
            )
        }
    }

    throw VC22TemporaryError.temporary
}


// =====================================================
// MARK: - 10 Swift Concurrency
//
// 企業用途：
// 使用 actor 保護多個 Task 共用的資料。
//
// 功能：
// TaskGroup 並行計算。
// actor 安全累加計數。
// =====================================================

private actor VC22SafeCounter {

    private var value = 0

    func increase() {
        value += 1
    }

    func current() -> Int {
        value
    }
}


// =====================================================
// MARK: - 12 OOP / Protocol / DI
//
// 企業用途：
// 使用 Protocol 分離商業規則。
// 使用 Dependency Injection 注入運費策略。
//
// 功能：
// 小於 500 元收取 60 元運費。
// 500 元以上免運。
// =====================================================

private protocol VC22ShippingPolicy {
    func fee(for subtotal: Int) -> Int
}

private struct VC22StandardShipping:
    VC22ShippingPolicy {

    func fee(for subtotal: Int) -> Int {
        return subtotal >= 500 ? 0 : 60
    }
}

private struct VC22CheckoutService {

    let shippingPolicy: any VC22ShippingPolicy

    func payable(subtotal: Int) -> Int {
        return subtotal + shippingPolicy.fee(
            for: subtotal
        )
    }
}


// =====================================================
// MARK: - 14 Git / Git Flow
//
// 企業用途：
// 檢查企業開發時的分支命名規則。
//
// 本輪功能：
// feature/cart-total 為有效名稱。
// bad branch 為不符合規則的名稱。
//
// 注意：
// 這只是分支命名驗證程式。
// 真正 git branch / commit / push 在 Terminal 操作。
// =====================================================

private func vc22ValidBranchName(
    _ name: String
) -> Bool {

    return name.hasPrefix("feature/")
        && name.count > "feature/".count
        && !name.contains(" ")
}


// =====================================================
// MARK: - 16 Scrum / 團隊協作
//
// 企業用途：
// 模擬 Sprint Task 的工作狀態。
//
// 狀態流程：
// 待辦 → 進行中 → 完成
// =====================================================

private enum VC22SprintStatus: String {
    case todo = "待辦"
    case doing = "進行中"
    case done = "完成"
}

private struct VC22SprintTask {

    let title: String

    private(set) var status: VC22SprintStatus = .todo

    mutating func start() {
        status = .doing
    }

    mutating func finish() {
        status = .done
    }
}


// =====================================================
// MARK: - ViewController 主畫面
//
// 本檔集中執行 22 項 Swift 功能。
//
// 不包含六項獨立 Swift 模組的商業邏輯。
// 不呼叫 Objective-C。
// =====================================================

@MainActor
final class ViewController: UIViewController {

    private let calculator = CartCalculator()

    private let resultLabel = UILabel()
    private let summaryLabel = UILabel()
    private let runButton = UIButton(type: .system)

    private var resultLabels: [Int: UILabel] = [:]
    private var completedNumbers = Set<Int>()

    private var hasShownIndependent = false
    private var appearedCount = 0
    private var uiTapCount = 0

    // 22 個不重複的實戰項目
    private let items: [(Int, String)] = [

        (1, "Swift 核心語言"),
        (2, "UIKit / Auto Layout"),
        (3, "SwiftUI"),
        (4, "UI / UX"),
        (5, "App Lifecycle"),

        (8, "JSON / Codable"),
        (9, "API 錯誤處理 / Retry"),
        (10, "Swift Concurrency"),

        (12, "OOP / Protocol / DI"),
        (13, "既有程式維護"),
        (14, "Git / Git Flow"),
        (16, "Scrum / 團隊協作"),

        (18, "效能耗時量測"),
        (19, "XCTest 前置案例"),
        (20, "XCUITest 前置識別碼"),

        (23, "第三方 SDK 偵測"),
        (24, "Push 通知狀態"),
        (25, "Keychain / SHA256"),
        (26, "Core Data / SQLite"),

        (27, "Tech Spec"),
        (28, "Code Review 風險掃描"),
        (30, "WebSocket / Socket 基礎")
    ]


    // =================================================
    // MARK: - 05 App Lifecycle
    //
    // 企業用途：
    // 了解 UIViewController 的生命週期。
    //
    // viewDidLoad：畫面建立。
    // viewDidAppear：畫面顯示。
    // =================================================

    override func viewDidLoad() {

        super.viewDidLoad()

        setupUI()

        showResult(
            5,
            "viewDidLoad 已執行；等待 viewDidAppear"
        )
    }

    override func viewDidAppear(
        _ animated: Bool
    ) {

        super.viewDidAppear(animated)

        appearedCount += 1

        showResult(
            5,
            "viewDidLoad / viewDidAppear 已執行；顯示次數 \(appearedCount)"
        )

        // 保留原本開啟六項獨立選單的功能。
        // 第一次出現時自動開啟，之後不重複彈出。

        guard !hasShownIndependent else {
            return
        }

        hasShownIndependent = true

        let independent =
            IndependentMenuViewController()

        independent.modalPresentationStyle =
            .pageSheet

        present(
            independent,
            animated: true
        )
    }


    // =================================================
    // MARK: - 02 UIKit / Auto Layout
    //
    // 企業用途：
    // 使用 UIKit 建立可捲動的程式畫面。
    //
    // 元件：
    // UIScrollView、UIStackView、UILabel、UIButton。
    //
    // 使用 Auto Layout 適應不同畫面尺寸。
    // =================================================

    private func setupUI() {

        view.backgroundColor = .systemBackground

        let scroll = UIScrollView()
        let stack = UIStackView()

        scroll.translatesAutoresizingMaskIntoConstraints =
            false

        stack.translatesAutoresizingMaskIntoConstraints =
            false

        stack.axis = .vertical
        stack.spacing = 12

        view.addSubview(scroll)
        scroll.addSubview(stack)

        NSLayoutConstraint.activate([

            scroll.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),

            scroll.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),

            scroll.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),

            scroll.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),

            stack.topAnchor.constraint(
                equalTo: scroll.contentLayoutGuide.topAnchor,
                constant: 16
            ),

            stack.bottomAnchor.constraint(
                equalTo: scroll.contentLayoutGuide.bottomAnchor,
                constant: -16
            ),

            stack.leadingAnchor.constraint(
                equalTo: scroll.contentLayoutGuide.leadingAnchor,
                constant: 16
            ),

            stack.trailingAnchor.constraint(
                equalTo: scroll.contentLayoutGuide.trailingAnchor,
                constant: -16
            ),

            stack.widthAnchor.constraint(
                equalTo: scroll.frameLayoutGuide.widthAnchor,
                constant: -32
            )
        ])

        // 畫面標題
        let title = UILabel()

        title.text =
            "22 項 iOS 企業實戰力｜V1 執行版"

        title.font =
            .preferredFont(forTextStyle: .title2)

        title.adjustsFontForContentSizeCategory = true
        title.numberOfLines = 0

        title.accessibilityTraits.insert(.header)

        stack.addArrangedSubview(title)

        // 執行結果統計
        summaryLabel.numberOfLines = 0
        summaryLabel.text = "待執行：0 / 22"

        stack.addArrangedSubview(summaryLabel)


        // =============================================
        // MARK: - 01 原本購物車介面
        //
        // 保留原本的兩個按鈕與識別碼。
        // =============================================

        let description = UILabel()

        description.text =
            "01 商品 A：100 × 2；商品 B：50 × 3"

        description.numberOfLines = 0

        stack.addArrangedSubview(description)

        resultLabel.text = "尚未計算"
        resultLabel.numberOfLines = 0

        resultLabel.accessibilityIdentifier =
            "totalResultLabel"

        stack.addArrangedSubview(resultLabel)

        // 正常計算按鈕
        let calculateButton = UIButton(type: .system)

        calculateButton.setTitle(
            "01 計算總金額",
            for: .normal
        )

        calculateButton.accessibilityIdentifier =
            "calculateButton"

        calculateButton.addTarget(
            self,
            action: #selector(calculateTotal),
            for: .touchUpInside
        )

        stack.addArrangedSubview(calculateButton)

        // 錯誤價格按鈕
        let errorButton = UIButton(type: .system)

        errorButton.setTitle(
            "01 測試錯誤價格",
            for: .normal
        )

        errorButton.accessibilityIdentifier =
            "errorButton"

        errorButton.addTarget(
            self,
            action: #selector(calculateInvalidPrice),
            for: .touchUpInside
        )

        stack.addArrangedSubview(errorButton)


        // =============================================
        // MARK: - 03 SwiftUI
        //
        // 使用 UIHostingController 嵌入 SwiftUI。
        // =============================================

        let hosting = UIHostingController(
            rootView: VC22CounterView()
        )

        addChild(hosting)

        stack.addArrangedSubview(hosting.view)

        hosting.view.heightAnchor.constraint(
            equalToConstant: 60
        ).isActive = true

        hosting.didMove(toParent: self)


        // =============================================
        // MARK: - 04 UI / UX
        //
        // 企業用途：
        // Dynamic Type、Accessibility、按鈕互動。
        // =============================================

        let uiButton = UIButton(type: .system)

        uiButton.setTitle(
            "04 UIKit 互動：點一下",
            for: .normal
        )

        uiButton.accessibilityIdentifier =
            "practiceUIButton"

        uiButton.addAction(
            UIAction { [weak self, weak uiButton] _ in

                guard let self else { return }

                self.uiTapCount += 1

                uiButton?.setTitle(
                    "04 UIKit 已點擊 \(self.uiTapCount) 次",
                    for: .normal
                )

                print(
                    "04 UIKit 點擊次數：\(self.uiTapCount)"
                )

            },
            for: .touchUpInside
        )

        stack.addArrangedSubview(uiButton)


        // =============================================
        // 22 項集中執行按鈕
        // =============================================

        runButton.setTitle(
            "執行本檔 22 項 V1 功能",
            for: .normal
        )

        runButton.accessibilityIdentifier =
            "run22Button"

        runButton.addTarget(
            self,
            action: #selector(runAll),
            for: .touchUpInside
        )

        stack.addArrangedSubview(runButton)


        // =============================================
        // 開啟原本另外六項 Swift 模組
        // =============================================

        let openSixButton = UIButton(type: .system)

        openSixButton.setTitle(
            "開啟另外 6 項 Swift 模組",
            for: .normal
        )

        openSixButton.addTarget(
            self,
            action: #selector(openIndependent),
            for: .touchUpInside
        )

        stack.addArrangedSubview(openSixButton)


        // =============================================
        // 建立 22 項結果顯示欄位
        // =============================================

        for (number, name) in items {

            let label = UILabel()

            label.font =
                .preferredFont(forTextStyle: .subheadline)

            label.adjustsFontForContentSizeCategory = true
            label.numberOfLines = 0

            label.accessibilityIdentifier =
                "practice_\(number)"

            label.text =
                String(format: "%02d", number)
                + " \(name)：尚未執行"

            resultLabels[number] = label

            stack.addArrangedSubview(label)
        }

        showResult(
            2,
            "UIScrollView / UIStackView / Auto Layout 已建立"
        )

        showResult(
            3,
            "SwiftUI Hosting 已建立，可點 +1 更新狀態"
        )

        showResult(
            4,
            "Dynamic Type、Accessibility ID、UIKit 按鈕已建立"
        )
    }


    // =================================================
    // MARK: - 開啟另外六項 Swift 模組
    //
    // 本檔不重複撰寫那六項商業邏輯。
    // =================================================

    @objc private func openIndependent() {

        let vc = IndependentMenuViewController()

        vc.modalPresentationStyle = .pageSheet

        present(
            vc,
            animated: true
        )
    }


    // =================================================
    // MARK: - 統一結果輸出
    //
    // 每一項顯示：
    // 1. 編號
    // 2. 技術名稱
    // 3. 實際取得的結果或準備資訊
    //
    // Simulator 與 Console 同時顯示。
    // =================================================

    private func showResult(
        _ number: Int,
        _ message: String
    ) {

        guard let name = items.first(
            where: { $0.0 == number }
        )?.1 else {
            return
        }

        let text =
            String(format: "%02d", number)
            + " \(name)：\(message)"

        resultLabels[number]?.text = text

        completedNumbers.insert(number)

        summaryLabel.text =
            "已取得 \(completedNumbers.count) / 22 項 V1 執行或準備資訊"

        print(text)
    }


    // =================================================
    // MARK: - 01 正常購物車計算
    //
    // 保留原本的 calculateButton 功能。
    // 預期結果：350 元。
    // =================================================

    @objc private func calculateTotal() {

        do {

            let amount = try calculator.total([

                CartItem(price: 100, quantity: 2),

                CartItem(price: 50, quantity: 3)
            ])

            resultLabel.text =
                "總金額：\(amount) 元"

            print(
                "01 Swift 正常計算：\(amount) 元"
            )

        } catch {

            resultLabel.text =
                "計算失敗：\(error)"
        }
    }


    // =================================================
    // MARK: - 01 錯誤價格防護
    //
    // 保留原本的 errorButton 功能。
    // 預期結果：負數價格被拒絕。
    // =================================================

    @objc private func calculateInvalidPrice() {

        do {

            _ = try calculator.total([

                CartItem(
                    price: -100,
                    quantity: 2
                )
            ])

            resultLabel.text =
                "錯誤：未攔截負數價格"

        } catch CartError.invalidPrice {

            resultLabel.text =
                "錯誤：價格不能小於 0"

            print(
                "01 Swift 錯誤價格防護：成功"
            )

        } catch {

            resultLabel.text =
                "其他錯誤：\(error)"
        }
    }


    // =================================================
    // MARK: - 22 項集中執行入口
    //
    // 本機項目先執行。
    // 非同步項目再使用 Task 執行。
    //
    // 不呼叫 Objective-C。
    // 不執行另外六項 Swift 功能。
    // =================================================

    @objc private func runAll() {

        runButton.isEnabled = false

        runLocalItems()

        Task { [weak self] in

            guard let self else { return }

            await self.runAsyncItems()

            self.runButton.isEnabled = true
        }
    }


    // =================================================
    // MARK: - 本機功能集中執行
    // =================================================

    private func runLocalItems() {


        // =============================================
        // MARK: - 01 Swift 核心語言
        //
        // 正常計算：350 元。
        // 負數價格：拒絕。
        // 整數溢位：拒絕。
        // =============================================

        do {

            let sum = try calculator.total([

                CartItem(price: 100, quantity: 2),

                CartItem(price: 50, quantity: 3)
            ])

            var invalid = false
            var overflow = false

            do {

                _ = try calculator.total([

                    CartItem(price: -1, quantity: 1)
                ])

            } catch CartError.invalidPrice {
                invalid = true
            }

            do {

                _ = try calculator.total([

                    CartItem(price: Int.max, quantity: 2)
                ])

            } catch CartError.overflow {
                overflow = true
            }

            resultLabel.text =
                "總金額：\(sum) 元"

            showResult(
                1,
                "總金額 \(sum) 元；負數拒絕 \(invalid)；溢位拒絕 \(overflow)"
            )

        } catch {

            showResult(
                1,
                "執行失敗：\(error)"
            )
        }


        // =============================================
        // MARK: - 08 JSON / Codable
        //
        // 實際將商品範例資料編碼成 JSON，
        // 再解碼還原。
        // =============================================

        do {

            let original = VC22Record(
                id: 8,
                title: "JSON Demo",
                completed: true
            )

            let data = try JSONEncoder().encode(
                original
            )

            let restored = try JSONDecoder().decode(
                VC22Record.self,
                from: data
            )

            showResult(
                8,
                "編碼 \(data.count) bytes；還原一致：\(restored == original)"
            )

        } catch {

            showResult(
                8,
                "編解碼失敗：\(error)"
            )
        }


        // =============================================
        // MARK: - 12 OOP / Protocol / DI
        //
        // 使用 Protocol 注入運費策略。
        //
        // 商品 350 元 + 運費 60 元 = 410 元。
        // =============================================

        let checkout = VC22CheckoutService(
            shippingPolicy: VC22StandardShipping()
        )

        showResult(
            12,
            "商品 350 元＋運費 60 元＝\(checkout.payable(subtotal: 350)) 元；Protocol 注入成功"
        )


        // =============================================
        // MARK: - 13 既有專案閱讀與維護
        //
        // 沿用原來的 CartCalculator，
        // 不重新建立計算邏輯。
        //
        // 將商品 B 數量改為 4。
        // 預期結果：400 元。
        // =============================================

        do {

            let changed = try calculator.total([

                CartItem(price: 100, quantity: 2),

                CartItem(price: 50, quantity: 4)
            ])

            showResult(
                13,
                "沿用 CartCalculator；商品 B 改為 4 件，金額 \(changed) 元"
            )

        } catch {

            showResult(
                13,
                "變更資料失敗：\(error)"
            )
        }


        // =============================================
        // MARK: - 14 Git / Git Flow
        //
        // 企業用途：分支命名規則檢查。
        //
        // 本機只執行驗證邏輯。
        // 不冒充已執行 Git Branch / PR。
        // =============================================

        let valid = vc22ValidBranchName(
            "feature/cart-total"
        )

        let invalid = vc22ValidBranchName(
            "bad branch"
        )

        showResult(
            14,
            "feature/cart-total 合法=\(valid)；bad branch 合法=\(invalid)；實際 Git 操作另外進行"
        )


        // =============================================
        // MARK: - 16 Scrum / 團隊協作
        //
        // 示範 Sprint 任務狀態變更。
        //
        // 待辦 → 進行中 → 完成
        // =============================================

        var task = VC22SprintTask(
            title: "完成商品價格顯示"
        )

        let before = task.status.rawValue

        task.start()

        let during = task.status.rawValue

        task.finish()

        showResult(
            16,
            "\(task.title)：\(before) → \(during) → \(task.status.rawValue)"
        )


        // =============================================
        // MARK: - 18 Instruments / 效能優化前置
        //
        // V1：使用程式碼測量排序耗時。
        //
        // 注意：
        // 這是程式運算時間，
        // 不是 Instruments 正式分析結果。
        // =============================================

        let start =
            ProcessInfo.processInfo.systemUptime

        let sorted = Array(
            (0..<5000).reversed()
        ).sorted()

        let milliseconds =
            (ProcessInfo.processInfo.systemUptime - start)
            * 1000

        showResult(
            18,
            String(
                format:
                    "排序正確=%@，耗時 %.2f ms；Instruments 第二輪",
                sorted.first == 0 ? "true" : "false",
                milliseconds
            )
        )


        // =============================================
        // MARK: - 19 XCTest / Unit Test 前置
        //
        // V1：執行可供單元測試使用的計算案例。
        //
        // 並未呼叫 XCTest。
        // 真正 XCTest 在第二輪執行。
        // =============================================

        let normalCase =
            (try? calculator.total([
                CartItem(price: 10, quantity: 3)
            ])) == 30

        let zeroCase =
            (try? calculator.total([
                CartItem(price: 0, quantity: 1)
            ])) == 0

        showResult(
            19,
            "純函式案例：10×3=30 \(normalCase)，0×1=0 \(zeroCase)；正式 XCTest 第二輪"
        )


        // =============================================
        // MARK: - 20 XCUITest 前置
        //
        // V1：建立 UI 測試可定位的識別碼。
        //
        // 實際 UI 自動化測試第二輪再做。
        // =============================================

        let idsOK =
            resultLabel.accessibilityIdentifier
                == "totalResultLabel"
            && runButton.accessibilityIdentifier
                == "run22Button"

        showResult(
            20,
            "可定位 totalResultLabel / run22Button：\(idsOK)；正式 XCUITest 第二輪"
        )


        // =============================================
        // MARK: - 23 SPM / CocoaPods / 第三方 SDK
        //
        // 企業用途：
        // 偵測目前專案可匯入的第三方模組。
        //
        // 不自行宣稱套件已安裝。
        // =============================================

        #if canImport(Alamofire)
        let alamofire = "已匯入"
        #else
        let alamofire = "未安裝"
        #endif

        #if canImport(SDWebImage)
        let sdWebImage = "已匯入"
        #else
        let sdWebImage = "未安裝"
        #endif

        showResult(
            23,
            "Alamofire：\(alamofire)；SDWebImage：\(sdWebImage)；套件操作第二輪"
        )


        // =============================================
        // MARK: - 24 Push Notification
        //
        // 企業用途：
        // 讀取 iOS 通知授權狀態。
        //
        // V1：只讀取授權資訊。
        // 不要求使用者授權。
        // 不冒充 APNs 推播成功。
        // =============================================

        UNUserNotificationCenter.current()
            .getNotificationSettings {
                [weak self] settings in

                let authorizationValue =
                    settings.authorizationStatus.rawValue

                Task { @MainActor in

                    self?.showResult(
                        24,
                        "通知授權狀態 rawValue=\(authorizationValue)；APNs 第二輪"
                    )
                }
            }


        // =============================================
        // MARK: - 25 App Security / Keychain
        //
        // 企業用途：
        // Keychain 安全儲存及讀取資料。
        // SHA256 計算雜湊值。
        //
        // V1：僅使用非敏感測試資料。
        // =============================================

        let keychainWorked = keychainDemo()

        let hash = SHA256.hash(
            data: Data("abc".utf8)
        )
        .map {
            String(format: "%02x", $0)
        }
        .joined()

        showResult(
            25,
            "Keychain 讀寫一致：\(keychainWorked)；SHA256 前8字：\(hash.prefix(8))"
        )


        // =============================================
        // MARK: - 27 Tech Spec
        //
        // 企業用途：
        // 撰寫技術規格文件內容。
        //
        // 本輪在 Console 輸出 Tech Spec 初稿，
        // 不另外新增文件或修改其他專案檔案。
        // =============================================

        let techSpec = """
        iOSPractice1127 V1 Tech Spec

        目標：
        整合 22 項 Swift 功能，
        展示 Simulator 與 Console 結果。

        架構：
        UIKit 主畫面
        SwiftUI 子畫面
        純 Swift 商業邏輯

        資料：
        Codable、Keychain、Core Data、
        URLSession WebSocket。

        風險：
        網路失敗、通知未授權、
        SDK 未安裝，須顯示實際狀態。

        範圍：
        第一輪執行成果。
        正式企業測試與驗收留第二輪。
        """

        print(
            "27 Tech Spec 內容：\n\(techSpec)"
        )

        showResult(
            27,
            "已在 Console 輸出目標、架構、資料、風險等 Tech Spec 初稿"
        )


        // =============================================
        // MARK: - 28 AI Code Review 前置
        //
        // 企業用途：
        // 找出可能造成程式風險的寫法。
        //
        // V1：使用本機字串掃描規則。
        // 不是實際 AI 模型審查。
        // =============================================

        let unsafeSource =
            "let result = try! JSONDecoder().decode(Model.self, from: data)"

        let issues = [
            "try!",
            "as!",
            "fatalError("
        ].filter {
            unsafeSource.contains($0)
        }

        showResult(
            28,
            "本機規則掃描發現 \(issues.count) 種風險：\(issues.joined(separator: ", "))；AI 審查第二輪"
        )
    }


    // =================================================
    // MARK: - 非同步執行項目
    //
    // 09 API Retry
    // 10 Swift Concurrency
    // 26 Core Data / SQLite
    // 30 WebSocket
    // =================================================

    private func runAsyncItems() async {


        // =============================================
        // MARK: - 09 API 錯誤處理 / Retry
        //
        // 第一次失敗，第二次成功。
        // 預期回傳 42。
        // =============================================

        do {

            var attemptCount = 0

            let answer = try await vc22Retry(
                maxAttempts: 2
            ) {

                attemptCount += 1

                if attemptCount == 1 {
                    throw VC22TemporaryError.temporary
                }

                return 42
            }

            showResult(
                9,
                "執行次數 \(attemptCount)；重試後回傳 \(answer)"
            )

        } catch {

            showResult(
                9,
                "重試失敗：\(error)"
            )
        }


        // =============================================
        // MARK: - 10 Swift Concurrency
        //
        // TaskGroup 並行計算平方總和。
        //
        // 1² + 2² + 3² + 4² = 30
        //
        // actor 安全執行十次累加。
        // 預期計數：10
        // =============================================

        let sumOfSquares = await withTaskGroup(
            of: Int.self,
            returning: Int.self
        ) { group in

            for number in 1...4 {

                group.addTask {
                    number * number
                }
            }

            var total = 0

            for await value in group {
                total += value
            }

            return total
        }

        let counter = VC22SafeCounter()

        await withTaskGroup(of: Void.self) { group in

            for _ in 0..<10 {

                group.addTask {
                    await counter.increase()
                }
            }
        }

        let count = await counter.current()

        showResult(
            10,
            "TaskGroup 平方和 \(sumOfSquares)；actor 安全計數 \(count)"
        )


        // =============================================
        // MARK: - 26 Core Data / SQLite
        //
        // 企業用途：
        // 本機資料庫儲存與查詢。
        //
        // 功能：
        // 1. 建立 Core Data Model。
        // 2. 開啟 SQLite Store。
        // 3. 寫入一筆資料。
        // 4. 查詢剛才寫入的資料。
        // =============================================

        do {

            let saved = try await coreDataDemo()

            showResult(
                26,
                "SQLite 資料庫寫入並查詢到資料：\(saved)"
            )

        } catch {

            showResult(
                26,
                "Core Data 執行失敗：\(error.localizedDescription)"
            )
        }


        // =============================================
        // MARK: - 30 WebSocket / Socket 基礎
        //
        // 企業用途：
        // 即時雙向訊息收發。
        //
        // 使用 URLSessionWebSocketTask。
        // 對 Echo Server 發送字串，
        // 再檢查收到的字串是否相同。
        //
        // 此項實作的是 WebSocket，
        // 不是低階 TCP / UDP 自訂協定。
        // =============================================

        do {

            let echoed = try await webSocketEchoDemo()

            showResult(
                30,
                "WebSocket 發送與接收內容一致：\(echoed)"
            )

        } catch {

            showResult(
                30,
                "WebSocket 無法完成收發：\(error.localizedDescription)"
            )
        }
    }


    // =================================================
    // MARK: - 25 Keychain 實作
    //
    // 使用測試資料：
    // 寫入 → 讀取 → 比較 → 刪除。
    //
    // 不使用真實密碼或 Token。
    // =================================================

    private func keychainDemo() -> Bool {

        let query: [String: Any] = [

            kSecClass as String:
                kSecClassGenericPassword,

            kSecAttrService as String:
                "iOSPractice1127.VC22.DemoOnly",

            kSecAttrAccount as String:
                "sample-account"
        ]

        // 清除前一次的示範資料
        SecItemDelete(query as CFDictionary)

        defer {
            SecItemDelete(query as CFDictionary)
        }

        let expected = Data(
            "demo-only".utf8
        )

        var add = query

        add[kSecValueData as String] = expected

        guard SecItemAdd(
            add as CFDictionary,
            nil
        ) == errSecSuccess else {

            return false
        }

        var read = query

        read[kSecReturnData as String] = true

        read[kSecMatchLimit as String] =
            kSecMatchLimitOne

        var output: CFTypeRef?

        let status = SecItemCopyMatching(
            read as CFDictionary,
            &output
        )

        return status == errSecSuccess
            && (output as? Data) == expected
    }


    // =================================================
    // MARK: - 26 Core Data / SQLite
    //
    // 程式內建立動態 Model。
    // 不需要額外新增 .xcdatamodeld。
    //
    // 寫入隨機 UUID，並立即查詢同一筆資料。
    // =================================================

    private func coreDataDemo() async throws -> Bool {

        // 定義 Entity
        let entity = NSEntityDescription()

        entity.name = "VC22PracticeEntry"

        entity.managedObjectClassName =
            NSStringFromClass(NSManagedObject.self)

        // 定義 token 欄位
        let field = NSAttributeDescription()

        field.name = "token"
        field.attributeType = .stringAttributeType
        field.isOptional = false

        entity.properties = [field]

        // 建立資料模型
        let model = NSManagedObjectModel()
        model.entities = [entity]

        // 建立 Core Data Container
        let container = NSPersistentContainer(
            name: "VC22PracticeData",
            managedObjectModel: model
        )

        // SQLite 檔案位置
        let folder = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0]

        let database = folder.appendingPathComponent(
            "VC22PracticeData.sqlite"
        )

        let description =
            NSPersistentStoreDescription(
                url: database
            )

        description.type = NSSQLiteStoreType

        container.persistentStoreDescriptions = [
            description
        ]

        // 載入資料庫
        try await withCheckedThrowingContinuation {
            (continuation: CheckedContinuation<Void, Error>) in

            container.loadPersistentStores {
                _, error in

                if let error {
                    continuation.resume(
                        throwing: error
                    )
                } else {
                    continuation.resume()
                }
            }
        }

        // 寫入一筆資料
        let context = container.viewContext

        let token = UUID().uuidString

        let object = NSManagedObject(
            entity: entity,
            insertInto: context
        )

        object.setValue(
            token,
            forKey: "token"
        )

        try context.save()

        // 查詢剛寫入的資料
        let request = NSFetchRequest<NSManagedObject>(
            entityName: "VC22PracticeEntry"
        )

        request.predicate = NSPredicate(
            format: "token == %@",
            token
        )

        let count = try context.count(
            for: request
        )

        return count == 1
    }


    // =================================================
    // MARK: - 30 WebSocket 實作
    //
    // 使用 WSS 連線。
    // 發送 UUID 字串。
    // 讀取 Echo 訊息。
    //
    // 最長約八秒後取消尚未完成的連線。
    //
    // 外部服務若不可連線，直接回傳錯誤，
    // 不假裝成功。
    // =================================================

    private func webSocketEchoDemo() async throws -> Bool {

        guard let url = URL(
            string: "wss://ws.postman-echo.com/raw"
        ) else {
            return false
        }

        let socket =
            URLSession.shared.webSocketTask(
                with: url
            )

        socket.resume()

        // 建立逾時取消機制
        let timeout = Task {

            do {

                try await Task.sleep(
                    nanoseconds: 8_000_000_000
                )

                socket.cancel(
                    with: .goingAway,
                    reason: nil
                )

            } catch {
                // 正常結束時取消計時器
            }
        }

        defer {

            timeout.cancel()

            socket.cancel(
                with: .normalClosure,
                reason: nil
            )
        }

        // 發送具有唯一識別碼的訊息
        let sent =
            "VC22-\(UUID().uuidString)"

        try await socket.send(
            .string(sent)
        )

        // 接收 Echo 訊息
        // 允許先收到其他伺服器訊息
        for _ in 0..<5 {

            let response =
                try await socket.receive()

            if case .string(let received) = response,
               received == sent {

                return true
            }
        }

        return false
    }
}
