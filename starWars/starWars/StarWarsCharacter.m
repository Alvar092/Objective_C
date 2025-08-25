//
//  StarWarsCharacter.m
//  starWars
//
//  Created by Álvaro Entrena Casas on 8/8/25.
//

#import "StarWarsCharacter.h"

@implementation StarWarsCharacter

+ (instancetype)starWarsCharacterWithFirstName:(NSString *)firstName
                                      lastName:(NSString *)lastName
                                         alias:(NSString *)alias {
    
    return [[self alloc]initWithFirstName:firstName
                                 lastName:lastName
                                    alias:alias];
}

+(instancetype) starWarsCharacterWithAlias:(NSString*) alias {
    return [[self alloc]initWithAlias: alias];
}

// Inicializador designado
-(instancetype) initWithFirstName:(NSString *)firstName
                         lastName:(NSString *)lastName
                            alias:(NSString *)alias {
    
    // Creo la version a pelo de la clase
    
    
    //Si self es true es que hay variable y entonces a las variables de instancia les creo getters
    if (self = [[StarWarsCharacter alloc] init]){
        _alias = alias;
        _lastName = lastName;
        _firstName = firstName;
    }
    
    // devuelvo el objeto
    return self;
}

-(instancetype) initWithAlias:(NSString *) alias {
    
    return [[StarWarsCharacter alloc] initWithFirstName:nil
                                               lastName:nil
                                                  alias:alias];
}

// Modifico description
- (NSString *)description
{
    return [NSString stringWithFormat:@"<%@: %@ %@ (aka %@)>",self.class,
            self.firstName, self.lastName, self.alias];
}


@end
