//
//  DashboardViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import Foundation

@Observable
final class DashboardViewModel {
    var stats = DashboardStatsModel(
        userName: "Alex",
        streakDays: 12,
        wordOfTheDay: "BRONTOSAURE",
        morphemes: [
            MorphemePart(morpheme: "brontē", meaning: "tonnerre"),
            MorphemePart(morpheme: "sauros", meaning: "lézard")
        ],
        learnedWordsCount: 85,
        learnedWordsGoal: 120,
        retentionPercent: 92,
        rootsCount: 15,
        rootsGoal: 30,
        dailyChallengeMinutes: 3
    )
    
    var showOriginAlert: Bool = false
    var showChallengeAlert: Bool = false
    
    var learnedWordsProgress: Double {
        Double(stats.learnedWordsCount) / Double(max(stats.learnedWordsGoal, 1))
    }
    
    var retentionProgress: Double {
        Double(stats.retentionPercent) / 100.0
    }
    
    var rootsProgress: Double {
        Double(stats.rootsCount) / Double(max(stats.rootsGoal, 1))
    }
}
