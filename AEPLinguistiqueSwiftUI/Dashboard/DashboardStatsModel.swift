//
//  DashboardStatsModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import Foundation

struct MorphemePart: Identifiable {
    let id = UUID()
    let morpheme: String
    let meaning: String
}

struct DashboardStatsModel {
    let userName: String
    let streakDays: Int
    let wordOfTheDay: String
    let morphemes: [MorphemePart]
    let learnedWordsCount: Int
    let learnedWordsGoal: Int
    let retentionPercent: Int
    let rootsCount: Int
    let rootsGoal: Int
    let dailyChallengeMinutes: Int
}
