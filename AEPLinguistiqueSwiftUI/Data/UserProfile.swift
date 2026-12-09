//
//  UserProfile.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 08/12/2026.
//
// ROMAIN CONFRERE

import Foundation
import Observation

@Observable
final class UserProfile {

    // MARK: - Properties

    var userName: String = "Clara"
    var avatarName: String = "clara_pp"
    var streakDays: Int = 12
    var studyingWords: [MotClass] = SampleData.allMots.filter(\.isStudying)

    // MARK: - Init

    init() {
        // Pre-validate one word so the Dashboard progress ring isn't empty at launch
        SampleData.coloriage.correctAnswersCount = 3
        SampleData.colorer.correctAnswersCount = 3
    }

    // MARK: - Computed Properties

    var masteredWords: [MotClass] {
        studyingWords.filter(\.isMastered)
    }

    var studyingRootsCount: Int {
        Set(studyingWords.compactMap { $0.racineMorph?.core }).count
    }
    
    var masteredRootsCount: Int {
        Set(masteredWords.compactMap { $0.racineMorph?.core }).count
    }
    
    var rootsProgress: Double {
        Double(masteredRootsCount) / Double(max(studyingRootsCount, 1))
    }
    
    var wordsProgress: Double {
        Double(masteredWords.count) / Double(max(studyingWords.count, 1))
    }
    
    // MARK: - Methods

    func isStudying(_ mot: MotClass) -> Bool {
        studyingWords.contains { $0.id == mot.id }
    }

    func toggleStudying(_ mot: MotClass) {
        if let index = studyingWords.firstIndex(where: { $0.id == mot.id }) {
            studyingWords.remove(at: index)
            mot.isStudying = false
        } else {
            studyingWords.append(mot)
            mot.isStudying = true
        }
    }
}
