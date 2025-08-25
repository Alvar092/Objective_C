//
//  Money.m
//  exchange
//
//  Created by Álvaro Entrena Casas on 12/8/25.
//

#import "Money.h"
#import "Wallet.h"

@interface Money()
@property (nonatomic, assign) double amount;
@end


@implementation Money

+(instancetype) dollarWithAmount:(double)amount {
    return [[self alloc] initWithAmount:amount currency:@"USD"];
}

+(instancetype) euroWithAmount:(double)amount {
    return [[self alloc] initWithAmount:amount currency:@"EUR"];
}


-(instancetype) initWithAmount:(double) amount
                      currency:(Currency*) currency{
    
    if(self = [super init]) {
        _amount = amount;
        _currency = currency;
    }
    return self;
}

-(Money *) times:(double) multiplier {
    return [[Money alloc] initWithAmount: self.amount * multiplier
                                currency: self.currency];
}

-(Money *) plus:(Money*) other {
    
    if([self.currency isEqual: other.currency]) {
        //devuelvo money
        return [[Money alloc]initWithAmount:self.amount + other.amount currency: self.currency];
    } else {
        // no me queda otra que devolver money
        return [[Wallet alloc]initWithMoneys:@[self, other]];
    }
}

-(BOOL)isEqual:(id) other
{
    //somos identicos
    if (other == self) {
        return YES;
    }
    // Nuestras clases no son las mismas
    if (![other isKindOfClass:[self class]]) {
        return NO;
    }
    
    // Toca comparar las propiedades puesto que no somos identicos
    // pero tenemos la misma clase
    return (fabs([self amount] - [other amount]) < 0.001) && ([[self currency] isEqual: [other currency]]);
}

- (NSUInteger)hash{
    // Creamos un procy para calcular el hash de ambas propiedades
    NSString * proxy =  [NSString stringWithFormat:@"%.2f %@", self.amount, self.currency];
    return [proxy hash];
}

-(double) amountValue {
    return _amount;
}
@end
