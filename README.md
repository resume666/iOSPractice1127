# iOSPractice1127 — iOS 企業高頻實戰力 29 項

**Swift × UIKit × SwiftUI × Objective-C × REST API × MVVM × Concurrency**

一個以企業 iOS 工程師職缺需求為基礎的整合實戰專案。根據先前整理的 30 家企業職缺內容，將常見技術能力整合到同一個 Xcode 專案，透過可執行的 Swift 與 Objective-C 程式，展示商業邏輯、UI、網路通訊、資料處理及基本工程實務。

**版本：V1 — 功能整合與執行展示**  
**更新日期：2026-12-03**  
**實戰項目：29 項 iOS 技術項目**  
**Flutter：第 29 項獨立規劃，不納入此 iOS 專案**

---

## 1. 專案目標

本專案以實際程式碼展示企業常見的 iOS 開發能力：

- 使用 Swift、UIKit、SwiftUI 建立 App 與商業邏輯。
- 使用 URLSession、Codable 處理網路資料。
- 使用 Protocol、Dependency Injection、MVVM 進行程式分層。
- 使用 Swift Concurrency、actor、TaskGroup 處理非同步工作。
- 使用 Core Data、Keychain 管理本機資料。
- 使用 WebSocket 示範即時雙向資料交換。
- 保留 Objective-C 類別，展示既有語言的開發能力。
- 透過 Simulator 與 Console 顯示各項 V1 執行結果。

本專案採兩階段方式進行：

**V1：** 整合程式、執行基本功能、記錄實際結果。  
**V2：** 深入測試、錯誤追蹤、效能分析、PR、CI/CD、TestFlight 等正式工程流程。

## 2. 專案架構

| 檔案 | 功能 | 項目數 |
|---|---|---:|
| `ViewController.swift` | Swift 主畫面與整合實戰 | 22 |
| `IndependentMenuViewController.swift` | 獨立 Swift 實戰模組 | 6 |
| `OCPriceCalculator.h` | Objective-C 類別與方法宣告 | — |
| `OCPriceCalculator.m` | Objective-C 商品金額計算 | 1 |
| **合計** | **29 個不同技術項目** | **29** |

Swift 與 Objective-C 各自獨立執行。Objective-C 在 Debug 模式下使用 `+load` 輸出 Console 結果，Swift 不直接呼叫 Objective-C，因此此專案目前不使用 Bridging Header。

## 3. ViewController.swift — 22 項整合實戰

| 編號 | 技術項目 | V1 實作功能 |
|---|---|---|
| 01 | Swift Core Language | 購物車金額計算、錯誤處理、整數溢位防護 |
| 02 | UIKit / Auto Layout | 使用 UIScrollView、UIStackView、Auto Layout 建立介面 |
| 03 | SwiftUI | 透過 UIHostingController 整合 SwiftUI，使用 @State 管理計數 |
| 04 | UI / UX | Dynamic Type、Accessibility Identifier、UIKit 按鈕互動 |
| 05 | App Lifecycle | 觀察 viewDidLoad、viewDidAppear 的執行 |
| 08 | JSON / Codable | JSONEncoder、JSONDecoder 編碼與解碼 |
| 09 | API Error Handling / Retry | 模擬暫時性失敗與重試邏輯 |
| 10 | Swift Concurrency | TaskGroup 並行計算、actor 安全計數 |
| 12 | OOP / Protocol / DI | 使用 Protocol 與 Dependency Injection 注入運費策略 |
| 13 | Existing Code Maintenance | 沿用 CartCalculator，修改商品數量並檢查計算結果 |
| 14 | Git / Git Flow | 本機 Git 分支命名規則檢查 |
| 16 | Scrum / Collaboration | 模擬 Sprint 任務狀態轉換 |
| 18 | Performance Measurement | 使用時間量測觀察排序運算耗時，作為 Instruments 前置練習 |
| 19 | XCTest Preparation | 執行可供 Unit Test 使用的購物車計算案例 |
| 20 | XCUITest Preparation | 設定並檢查 UI 元件的 Accessibility Identifier |
| 23 | Third-party SDK | 偵測 Alamofire、SDWebImage 模組是否可匯入 |
| 24 | Push Notification | 讀取 iOS 通知授權狀態 |
| 25 | App Security | Keychain 測試資料寫入／讀取、SHA256 雜湊 |
| 26 | Core Data / SQLite | 建立本機資料庫、寫入並查詢資料 |
| 27 | Technical Specification | 在 Console 輸出 Tech Spec 技術規格初稿 |
| 28 | Code Review Preparation | 本機字串規則掃描，辨識 `try!` 等高風險寫法 |
| 30 | WebSocket | 使用 URLSessionWebSocketTask 進行 Echo 訊息收發 |

### V1 實際觀察的執行結果

以下為本次 Xcode Console 已提供的部分執行紀錄：

| 項目 | 觀察結果 |
|---|---|
| 01 Swift | 購物車 350 元；負數與溢位防護皆為 `true` |
| 08 Codable | JSON 編碼 45 bytes；還原一致為 `true` |
| 09 Retry | 第 2 次嘗試取得 42 |
| 10 Concurrency | TaskGroup 平方和 30；actor 計數 10 |
| 12 Protocol / DI | 商品 350 元＋運費 60 元＝410 元 |
| 13 Code Maintenance | 修改商品數量後，金額為 400 元 |
| 16 Scrum | 待辦 → 進行中 → 完成 |
| 18 Performance | 排序結果正確；單次量測為 3.53 ms |
| 19 Unit Test Preparation | 兩組計算案例條件皆為 `true` |
| 20 UI Test Preparation | Accessibility Identifier 檢查為 `true` |
| 23 SDK Detection | Alamofire 與 SDWebImage 均顯示未安裝 |
| 25 Keychain | 讀寫一致為 `true` |
| 26 Core Data | SQLite 寫入及查詢結果為 `true` |
| 28 Risk Scan | 偵測到一種風險寫法：`try!` |
| 30 WebSocket | 發送與接收內容一致為 `true` |

其餘項目也有對應的 V1 Console 輸出。上述結果代表本機示範程式已取得相應輸出，不代表各技術項目的正式企業驗收全部完成。

## 4. IndependentMenuViewController.swift — 6 項獨立 Swift 實戰

此檔案負責六項獨立 Swift 模組，透過單一按鈕集中執行並顯示結果。

| 編號 | 技術項目 | 實作內容 |
|---|---|---|
| 07 | REST API / URLSession | 呼叫 HTTPS GET API，檢查 HTTP 狀態並以 Codable 解析 JSON |
| 11 | MVVM / Repository | 使用 Model、Repository、ViewModel 分離商品資料與計算邏輯 |
| 15 | PR / Code Review Preparation | 實作折扣邏輯，拒絕負數與超額折扣 |
| 17 | Debug / Crash Prevention | 使用安全索引檢查，避免陣列越界 |
| 21 | CI / GitHub Actions Preparation | 模擬品質檢查全部通過或失敗阻擋的判斷條件 |
| 22 | App Store / TestFlight Preparation | 讀取 Bundle ID、Version、Build |

### 六項預期執行結果

- **07 REST API：** 網路正常時，HTTP 200 並顯示解碼資料。
- **11 MVVM：** 耳機 450 元 × 2，總金額 900 元。
- **15 Code Review 邏輯：** 折扣後 450 元，錯誤折扣受到拒絕。
- **17 Crash Prevention：** 不合法陣列索引受到攔截。
- **21 CI Gate：** 本機邏輯分別展示允許與阻擋條件。
- **22 TestFlight 資訊：** 顯示目前 App 的 Bundle ID、Version、Build。

以上為程式設計的 V1 預期輸出。六項獨立模組的完整 Console 紀錄尚待補入本 README。

## 5. OCPriceCalculator — Objective-C 獨立實戰

**編號：06 — Objective-C**

本項透過兩個原生 Objective-C 檔案實作：

- `OCPriceCalculator.h`：宣告商品金額計算類別及方法。
- `OCPriceCalculator.m`：執行商品金額運算，使用 NSLog 輸出結果。

### 實際觀察的 Console 結果

```text
[06 Objective-C] 企業實戰力

商品 A
單價：100 元
數量：2
小計：200 元

商品 B
單價：50 元
數量：3
小計：150 元

購物車總金額：350 元
[06 Objective-C] 執行完成
```

本項與 Swift 程式分開運作，不需要 Swift 呼叫 Objective-C，也不需要 Bridging Header。

`+load` 僅用於此 V1 Debug 執行展示，不作為正式 App 商業流程的架構建議。

## 6. 如何執行專案

1. 使用 Xcode 開啟 `iOSPractice1127.xcodeproj`。
2. 選擇 iPhone Simulator。
3. 按 `Command + R` 執行 App。
4. 開啟 Xcode Console 查看程式輸出。
5. 主畫面提供 22 項 V1 整合功能與商品計算按鈕。
6. 獨立選單提供另外六項 Swift 功能。
7. Objective-C 會在 Debug 啟動時獨立輸出 Console 訊息。

REST API 與 WebSocket 項目需要網路連線，結果可能受到外部服務狀態影響。

## 7. 目前完成範圍與限制

### V1 — 功能整合及結果展示

- 原定 29 個 iOS 實戰項目已分配至對應程式檔案。
- `ViewController.swift` 的 22 個編號已有本次提供的 Console 輸出。
- Objective-C 的商品計算已有本次提供的 Console 輸出。
- 六項獨立 Swift 功能已有對應程式實作，完整執行紀錄待補。

### V2 — 後續正式驗收

- XCTest 單元測試與 XCUITest 自動化測試。
- Debug、Crash Log 與 Instruments 效能分析。
- 真正的 Git 分支、Pull Request、Code Review 流程。
- GitHub Actions CI/CD Workflow。
- 第三方套件實際安裝與使用。
- APNs 推播整合。
- App Archive、TestFlight 發布流程。
- 更完整的架構、例外情境與 AI 輔助程式碼審查。

**重要說明：** V1 中的 CI Gate、PR、XCTest、XCUITest、TestFlight、AI Code Review 等項目，部分為本機邏輯示範或前置準備，不應視為相應平台或工具已正式完成驗收。

## 8. 專案定位

本 Repository 是面向 iOS 工程師求職的企業技術實戰展示專案，重點在於：

**將職缺需求轉換為實際 Swift／Objective-C 程式碼，透過可執行的功能與真實輸出展示技術能力，並持續補強企業要求的完整工程流程。**

下一階段將持續補充正式驗收紀錄、執行畫面、技術文件與程式碼改善成果。
