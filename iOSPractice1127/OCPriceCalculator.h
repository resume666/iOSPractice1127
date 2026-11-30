//
//  OCPriceCalculator.h
//  iOSPractice1127
//
//  Created by 施昶澤 on 2026/11/30.
//
#import <Foundation/Foundation.h>

@interface OCPriceCalculator : NSObject

- (NSInteger)calculateWithPrice:(NSInteger)price
                       quantity:(NSInteger)quantity
    NS_SWIFT_NAME(calculate(price:quantity:));

@end
