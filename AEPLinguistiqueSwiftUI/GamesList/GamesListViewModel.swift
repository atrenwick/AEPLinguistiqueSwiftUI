//
//  GamesListViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import Foundation

@Observable
final class GamesListViewModel {
    var streakDays: Int = 12
    var level: Int = 5
    var tournamentTimeRemaining: String = "14h 32min"
    var showTournamentAlert: Bool = false
    
    var games: [GameItemModel] = [
        GameItemModel(
            title: "Flashcards",
            iconName: "rectangle.on.rectangle.angled",
            completionPercent: 60,
            destination: .flashcards
        ),
        GameItemModel(
            title: "Morpho-Forge",
            iconName: "hammer.fill",
            completionPercent: 45,
            destination: .morphoForge
        ),
        GameItemModel(
            title: "Synonymes",
            iconName: "arrow.left.arrow.right",
            completionPercent: 80,
            destination: .synonyms
        ),
        GameItemModel(
            title: "L'Intrus",
            iconName: "eye.trianglebadge.exclamationmark",
            completionPercent: 20,
            destination: .intruder
        )
    ]
}
