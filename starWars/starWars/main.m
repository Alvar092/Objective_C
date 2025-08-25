//
//  main.m
//  starWars
//
//  Created by Álvaro Entrena Casas on 8/8/25.
//

#import <Foundation/Foundation.h>
#import "StarWarsCharacter.h"

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        /*
         Crear una instancia
         */
        //StarWarsCharacter * chewie = [[StarWarsCharacter alloc]init];
        
        StarWarsCharacter * yoda = [[StarWarsCharacter alloc] initWithFirstName:@"Minch"
                                                                     lastName:@"Yoda"
                                                                          alias:@"Master Yoda"];
        NSLog(@"Hola %@", yoda);
        
        // StarWarsCharacter * c3po = [[StarWarsCharacter alloc] initWithAlias:@"C-3PO"];
        StarWarsCharacter * c3po = [StarWarsCharacter starWarsCharacterWithAlias:(NSString *)@"C3PO"];
        
        NSLog(@"%@", c3po);
        
    }
    return 0;
}
