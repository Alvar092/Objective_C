//
//  euroTest.m
//  exchangeTests
//
//  Created by Álvaro Entrena Casas on 12/8/25.
//

#import <XCTest/XCTest.h>
#import "Money.h"
#import "Broker.h"
#import "Wallet.h"

@interface MoneyTest : XCTestCase

@property Money *fiveEuros;
@property Money *tenEuros;
@property Money *fiveDollars;
@property Money *tenDollars;
@property Money *dollar;
@property Money *euro;

@property (nonatomic, strong) Broker *broker;

@end

@implementation MoneyTest

- (void)setUp {
    self.fiveEuros = [Money euroWithAmount:5];
    self.tenEuros = [Money euroWithAmount:10];
    self.dollar = [Money dollarWithAmount:1];
    self.fiveDollars = [Money dollarWithAmount: 5];
    self.tenDollars = [Money dollarWithAmount:10];
    self.euro = [Money euroWithAmount:1];
    
    self.broker = [[Broker alloc] init];
}

- (void)tearDown {
    self.fiveEuros = nil;
    self.tenEuros = nil;
    self.dollar = nil;
    self.euro = nil;
}


-(void) testCurrency {
    
    XCTAssertEqualObjects(@"USD", self.dollar.currency);
    XCTAssertEqualObjects(@"EUR", self.euro.currency);
    
    XCTAssertNotEqualObjects([self.euro currency],[self.dollar currency]);
}

-(void) testMultiplication {
    Money *five = [[Money alloc]initWithAmount: 5 currency:@"USD"];
    Money *ten = [[Money alloc]initWithAmount:10 currency:@"USD"];
    
    XCTAssertEqualObjects(ten, [five times: 2]);
    XCTAssertNotEqualObjects(ten, [five times: 3]);
}

-(void) testEquality{
    Money *five = [[Money alloc] initWithAmount: 5 currency:@"USD"];
    Money *otherFive = [[Money alloc] initWithAmount: 5 currency:@"USD"];
    Money *ten = [[Money alloc] initWithAmount: 10 currency:@"USD"];
    
    XCTAssertEqualObjects(five, five);
    XCTAssertEqualObjects(five, otherFive);
    XCTAssertNotEqual(ten, five);
}

-(void) testHash {
    Money *five = [[Money alloc]initWithAmount:5 currency:@"EUR"];
    Money *otherFive = [[Money alloc]initWithAmount:5 currency:@"EUR"];
    
    XCTAssertEqual([five hash], [otherFive hash], @"Dos objetos equivalentes tienen que tener el mismo  hash");
}

-(void) testSimpleAddition {
    Money *sum = [[Money dollarWithAmount: 5] plus: [Money dollarWithAmount:5]];
    
    XCTAssertEqualObjects(sum, [Money dollarWithAmount:10], @"The sum of dollars should be equal to the total");
}

-(void) testSimpleAdditionWithReduction {
    Broker *broker  = [[Broker alloc] init];
    
    Money *sum = [[Money dollarWithAmount:5] plus: [Money dollarWithAmount:5]];
    
    Money *reduced = [broker reduce: sum toCurrency: @"USD"];
    
    XCTAssertEqualObjects(reduced, [Money dollarWithAmount:10], @"The sum of dollars should be equal to the total");
}

-(void) testCreateWallet {
    
    XCTAssertNotNil([[Wallet alloc]init]);
    XCTAssertNotNil([[Wallet alloc]initWithAmount:3 currency:@"BTC"]);
}

-(void) testReduceSameCurrency {
    Money *result = [self.broker reduce: self.fiveDollars toCurrency: @"USD"];
    
    XCTAssertEqualObjects(result, self.fiveDollars, @"Converting to same currency should return the same money");
    XCTAssertEqual([result amountValue], 5, @"Amount should remain the samen");
    XCTAssertEqual(result.currency, @"USD");
}

-(void) testReduceDifferentCurrency {
    [self.broker addRate:0.85 fromCurrency:@"USD" toCurrency:@"EUR"];
        
    Money *result = [self.broker reduce:self.tenDollars toCurrency:@"EUR"];
    
    XCTAssertEqual([result amountValue],8.50 , @"10 USD should convert to 8.50 EUR");
    XCTAssertEqualObjects(result.currency, @"EUR", @"Currency should be EUR");
}

@end
