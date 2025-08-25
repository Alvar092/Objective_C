//
//  Money.h
//  exchange
//
//  Created by Álvaro Entrena Casas on 12/8/25.
//

#import <Foundation/Foundation.h>



/*
 Una especie de typealias para C que me permite referirme a la cadena como Currency.
 Si algun día creo la clase Currency, no tengo que cambiar el codigo
 */
typedef NSString Currency;


@interface Money : NSObject

@property (copy, readonly) Currency* currency;

+(instancetype) dollarWithAmount:(double) amount;
+(instancetype) euroWithAmount:(double) amount;


// Inicializador designado
-(instancetype) initWithAmount:(double) amount
                      currency:(Currency*) currency;

-(Money*) times:(double) multiplier;
-(Money*) plus:(Money*) other;

-(double)amountValue;
 
@end
