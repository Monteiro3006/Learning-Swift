//
//  MemoryGame.swift
//  Memorize
//
//  Created by Cehpas Monteiro on 29/08/25.
//

import Foundation

struct MemoryGame<CardContent>{
    var cards:[Card]
    
    func choose(_ card: Card){
        
    }
    
    init(numberOfPerOfCard:Int){
        cards = [Card]()
        for pairIndex in 0..<numberOfPerOfCard{
            
        }
    }
    
    struct Card{
        var flapped:Bool = false
        var isMatched:Bool = false
        var content:CardContent
    }
}
