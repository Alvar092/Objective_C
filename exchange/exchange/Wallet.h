//
//  Wallet.h
//  exchange
//
//  Created by Álvaro Entrena Casas on 13/8/25.
//

#import "Money.h"



@interface Wallet : Money

-(instancetype) initWithMoneys: (NSArray*) moneys;
-(void) add:(Money*) newMoney;

@end


