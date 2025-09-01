//
//  EmojiMemoryGame.swift
//  Memorize
//
//  Created by Cehpas Monteiro on 29/08/25.
//

import SwiftUI

class EmojiMemoryGame{
    private var model: MemoryGame<String> = MemoryGame(numberOfPerOfCard: 2)
    
    
    var cards:Array<MemoryGame<String>.Card>{
        return model.cards
    }
    
    
    
    
}

