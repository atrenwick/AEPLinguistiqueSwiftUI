//
//  GameItemModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import Foundation

enum GameDestinationType {
    case flashcards
    case morphoForge
    case synonyms
    case intruder
}

struct GameItemModel: Identifiable {
    let id = UUID()
    let title: String
    let iconName: String
    let completionPercent: Int
    let destination: GameDestinationType
}
