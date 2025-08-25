//
//  Wallet.m
//  exchange
//
//  Created by Álvaro Entrena Casas on 13/8/25.
//

#import "Wallet.h"

@interface Wallet ()
@property NSMutableArray *moneys;
@end
@implementation Wallet

- (instancetype)initWithAmount:(double)amount
                      currency:(Currency *)currency{
    if(self = [super init]) {
        Money* first = [[Money alloc]initWithAmount: amount currency: currency];
        _moneys = [NSMutableArray arrayWithObject: first];
    }
    return self;
}

-(instancetype) initWithMoneys: (NSArray*) moneys {
    if (self == super.init) {
        _moneys = [moneys mutableCopy];
    }
    return self;
}


-(void) add:(Money*) newMoney {
    [self.moneys addObject: newMoney];
}

-(Money*) times:(double) multiplier {
    
    NSMutableArray *newMoneys = [[NSMutableArray alloc] init];
    
    for (Money* each in self.moneys) {
        [newMoneys addObject:[each times: multiplier]];
    }
    return [[Wallet alloc] initWithMoneys:newMoneys];
}

-(Money *) plus:(Money*) other {
    NSMutableArray *newArray = [[NSMutableArray alloc] init];
    [newArray addObject:other];
    
    return [[Wallet alloc] initWithMoneys:newArray];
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
    return [self.moneys isEqual:[other moneys]];
}

-(NSUInteger)hash {
    return [self.moneys hash];
}
@end
