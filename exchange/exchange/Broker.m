//
//  Broker.m
//  exchange
//
//  Created by Álvaro Entrena Casas on 13/8/25.
//

#import "Broker.h"

@interface Broker()
@property (nonatomic, strong) NSMutableDictionary *exchangeRates;
@end

@implementation Broker

-(instancetype) init {
    if (self = [super init]) {
        _exchangeRates = [[NSMutableDictionary alloc] init];
    }
    return self;
}

-(Money*) reduce:(Money*) money
      toCurrency:(Currency*) toCurrency {
    if ([money.currency isEqualToString: toCurrency]) {
        return money;
    }
    
    double rate = [self rateFromCurrency: money.currency toCurrency: toCurrency];
    
    double convertedAmount = (double)([money amountValue] * rate);
    
    return [[Money alloc] initWithAmount:convertedAmount currency:toCurrency];
}

- (void)addRate:(double)rate fromCurrency:(Currency*)fromCurrency toCurrency:(Currency*)toCurrency {
    // Crear una clave única para la conversión
    NSString *key = [NSString stringWithFormat:@"%@_%@", fromCurrency, toCurrency];
    [self.exchangeRates setObject:@(rate) forKey:key];
    
    // También agregar la tasa inversa automáticamente
    NSString *inverseKey = [NSString stringWithFormat:@"%@_%@", toCurrency, fromCurrency];
    [self.exchangeRates setObject:@(1.0/rate) forKey:inverseKey];
}

- (double)rateFromCurrency:(Currency*)fromCurrency toCurrency:(Currency*)toCurrency {
    // Si es la misma divisa, la tasa es 1.0
    if ([fromCurrency isEqualToString:toCurrency]) {
        return 1.0;
    }
    
    // Buscar la tasa en el diccionario
    NSString *key = [NSString stringWithFormat:@"%@_%@", fromCurrency, toCurrency];
    NSNumber *rateNumber = [self.exchangeRates objectForKey:key];
    
    if (rateNumber) {
        return [rateNumber doubleValue];
    }
    
    // Si no encontramos la tasa, podríamos lanzar una excepción o retornar 1.0
    // Por simplicidad, retornamos 1.0 (sin conversión)
    NSLog(@"Warning: No exchange rate found for %@ to %@", fromCurrency, toCurrency);
    return 1.0;
}



@end
