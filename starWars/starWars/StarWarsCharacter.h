//
//  StarWarsCharacter.h
//  starWars
//
//  Created by Álvaro Entrena Casas on 8/8/25.
//

#import <Foundation/Foundation.h>
// @import Foundation;



@interface StarWarsCharacter : NSObject

@property NSString * firstName; // propiedad de tipo puntero a NSString que se llama firstName
@property NSString * lastName;
@property NSString * alias;

+(instancetype) starWarsCharacterWithFirstName:(NSString*) firstName
                                      lastName: (NSString*) lastName
                                         alias:(NSString*) alias;

+(instancetype) starWarsCharacterWithAlias:(NSString*) alias;

// Inicializador designado
-(instancetype) initWithFirstName:(NSString*) firstName
               lastName:(NSString*) lastName
                  alias:(NSString*) alias;

// Inits de conveniencia
-(instancetype) initWithAlias: (NSString*) alias;

@end


