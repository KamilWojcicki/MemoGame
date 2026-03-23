//
//  MemoGameModel.swift
//  MemoryGame
//
//  Created by Kamil Wójcicki on 16/03/2026.
//

import Foundation

struct MemoGameModel<CardContent: Equatable> {
    private(set) var cards: [Card]
    private(set) var mainCard: Card?
    
    init(numberOfCards: Int, cardContentFactory: (Int) -> CardContent) {
        cards = []
        for index in 0..<numberOfCards {
            let content = cardContentFactory(index)
            cards.append(Card(id: "\(index)", content: content))
        }
        
        mainCard = cards.randomElement()
    }
    
    mutating func choose(_ card: Card) {
        
    }
    
    mutating func shuffle() {
        cards.shuffle()
        
        mainCard = cards.randomElement()
    }
    
    struct Card: Equatable, Identifiable {
        let id: String
        var isFaceUp: Bool = true
        var isMatched: Bool = false
        let content: CardContent
        
        static func == (lhs: MemoGameModel<CardContent>.Card, rhs: MemoGameModel<CardContent>.Card) -> Bool {
            return lhs.id == rhs.id &&
                   lhs.content == rhs.content &&
                   lhs.isFaceUp == rhs.isFaceUp &&
                   lhs.isMatched == rhs.isMatched
        }
    }
}
