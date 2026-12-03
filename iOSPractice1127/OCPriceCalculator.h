//
//  OCPriceCalculator.h
//  iOSPractice1127
//
//  Created by 施昶澤 on 2026/11/30.
//

//
//  OCPriceCalculator.h
//  iOSPractice1127
//
//  ====================================================
//  第 06 項：Objective-C 企業實戰力
//  ====================================================
//
//  企業用途：
//  使用 Objective-C 建立商品金額計算類別，
//  展示 Objective-C 類別宣告與方法設計。
//
//  本檔案負責：
//  1. 宣告 OCPriceCalculator 類別。
//  2. 宣告商品小計的計算方法。
//
//  計算公式：
//  商品小計 = 商品單價 × 購買數量
//
//  第一輪：執行程式並查看 Console。
//  第二輪：正式測試與驗收。
//
//  不需要 Bridging Header。
//  不由 Swift 直接呼叫。
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// MARK: - 06 Objective-C 商品金額計算

@interface OCPriceCalculator : NSObject

// ----------------------------------------------------
// 方法：calculateWithPrice:quantity:
//
// 功能：計算單項商品小計。
//
// price：商品單價（元）
// quantity：購買數量
//
// 回傳：商品小計（元）
//
// 範例：
// 100 × 2 = 200
// 50 × 3 = 150
// ----------------------------------------------------

+ (NSInteger)calculateWithPrice:(NSInteger)price
                       quantity:(NSInteger)quantity;

@end

NS_ASSUME_NONNULL_END
