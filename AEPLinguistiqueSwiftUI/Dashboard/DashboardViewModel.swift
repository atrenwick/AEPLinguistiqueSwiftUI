//
//  DashboardViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//  Modifié par Adam le 08/12/2026

import Foundation

@Observable
final class DashboardViewModel {
    
    let wordOfTheDay: MotClass
    var stats = DashboardStatsModel(
        wordOfTheDay: "brontosaure",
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
    var wordOfTheDayText: String {
        return "Du grec ancien brontē (tonnerre) et sauros (lézard)."
    }

    var wordOfTheDayOrigin: String {
        return "Origine: \(stats.wordOfTheDay)"
    }
    let dailyChallengeNamestring: String = "Défi du jour"
    var dailyChallengeText: String {
        return "Session rapide de \(stats.dailyChallengeMinutes) minutes prête à être reliée aux mini-jeux."
    }
    // méthodes
    static func generateWordOfTheDay()-> MotClass {
        SampleData.allMots
            .filter {$0.isWotdEligible == true }
            .randomElement() ?? SampleData.indescriptible
    }
    
    init(
        wordOfTheDay: MotClass? = nil
    ) {
        self.wordOfTheDay = Self.generateWordOfTheDay()
    }
    
    
    
}
