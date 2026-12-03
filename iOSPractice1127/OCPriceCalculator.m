//
//  OCPriceCalculator.m
//  iOSPractice1127
//
//  Created by 施昶澤 on 2026/11/30.
//


//
//  OCPriceCalculator.m
//  iOSPractice1127
//
//  ====================================================
//  第 06 項：Objective-C 企業實戰力
//  ====================================================
//
//  企業用途：
//  使用 Objective-C 完成商品金額計算，
//  展示 .h 宣告、.m 實作及 NSLog 輸出。
//
//  執行內容：
//  1. 商品 A：100 元 × 2 = 200 元
//  2. 商品 B：50 元 × 3 = 150 元
//  3. 購物車總金額：350 元
//  4. 將實際運算結果輸出至 Console
//
//  執行方式：
//  在 Xcode 使用 Debug 模式啟動 App。
//  Objective-C 類別載入時自動執行。
//
//  第一輪：只做程式執行與結果顯示。
//  第二輪：正式測試與驗收。
//
//  本類別獨立執行，不透過 Swift 呼叫。
//  不需要 Bridging Header。
//

#import "OCPriceCalculator.h"


// ====================================================
// MARK: - 06 Objective-C 商品計算類別
// ====================================================

@implementation OCPriceCalculator


// ====================================================
// MARK: - 商品小計計算方法
//
// 企業用途：
// 集中處理商品單價與數量的乘法運算。
//
// 輸入：
// price = 商品單價
// quantity = 購買數量
//
// 輸出：
// subtotal = 商品小計
//
// 本 V1 示範使用小額正整數商品資料。
// ====================================================

+ (NSInteger)calculateWithPrice:(NSInteger)price
                       quantity:(NSInteger)quantity {

    // 計算商品小計
    NSInteger subtotal = price * quantity;

    // 回傳運算結果
    return subtotal;
}


// ====================================================
// MARK: - Objective-C 獨立執行入口
//
// 使用 Objective-C Runtime 的 +load 方法。
//
// 執行時機：
// Debug 模式下，App 載入本類別時自動執行。
//
// 不需要 ViewController 呼叫。
// 不需要 Swift 呼叫。
// 不需要 Bridging Header。
//
// 注意：
// +load 僅作 V1 獨立展示。
// 正式企業 App 不建議在 +load 執行業務流程。
// ====================================================

#if DEBUG

+ (void)load {

    @autoreleasepool {

        // --------------------------------------------
        // 06-1 商品 A 金額計算
        //
        // 單價：100 元
        // 數量：2
        // 預期小計：200 元
        // --------------------------------------------

        NSInteger priceA = 100;
        NSInteger quantityA = 2;

        NSInteger subtotalA =
            [OCPriceCalculator
                calculateWithPrice:priceA
                          quantity:quantityA];


        // --------------------------------------------
        // 06-2 商品 B 金額計算
        //
        // 單價：50 元
        // 數量：3
        // 預期小計：150 元
        // --------------------------------------------

        NSInteger priceB = 50;
        NSInteger quantityB = 3;

        NSInteger subtotalB =
            [OCPriceCalculator
                calculateWithPrice:priceB
                          quantity:quantityB];


        // --------------------------------------------
        // 06-3 購物車總金額計算
        //
        // 商品 A：200 元
        // 商品 B：150 元
        //
        // 總金額：350 元
        // --------------------------------------------

        NSInteger total = subtotalA + subtotalB;


        // --------------------------------------------
        // 06-4 輸出 Objective-C 執行結果
        //
        // NSLog 將實際計算結果輸出至
        // Xcode Debug Console。
        // --------------------------------------------

        NSLog(@"====================================");
        NSLog(@"[06 Objective-C] 企業實戰力");
        NSLog(@"====================================");

        NSLog(@"[06 Objective-C] 商品 A");
        NSLog(@"單價：%ld 元", (long)priceA);
        NSLog(@"數量：%ld", (long)quantityA);
        NSLog(@"小計：%ld 元", (long)subtotalA);

        NSLog(@"------------------------------------");

        NSLog(@"[06 Objective-C] 商品 B");
        NSLog(@"單價：%ld 元", (long)priceB);
        NSLog(@"數量：%ld", (long)quantityB);
        NSLog(@"小計：%ld 元", (long)subtotalB);

        NSLog(@"------------------------------------");

        NSLog(@"[06 Objective-C] 購物車總金額：%ld 元",
              (long)total);

        NSLog(@"[06 Objective-C] 執行完成");

        NSLog(@"====================================");
    }
}

#endif

@end
