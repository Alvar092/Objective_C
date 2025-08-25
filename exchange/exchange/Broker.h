//
//  Broker.h
//  exchange
//
//  Created by Álvaro Entrena Casas on 13/8/25.
//

#import <Foundation/Foundation.h>
#import "Money.h"


@interface Broker : NSObject

-(Money*) reduce: (Money*) money
      toCurrency: (Currency*) toCurrency;

-(void) addRate:(double)rate fromCurrency:(Currency*)fromCurrency toCurrency:(Currency*)toCurrency;

-(double) rateFromCurrency: (Currency*)fromCurrency toCurrency:(Currency*)toCurrency;

@end

