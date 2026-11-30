//
//  SynonymsGameModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import Foundation
/// structure qui contient les synonymes + l'intrus, mélangés,  + l'ID de l'intrus
struct SynonymGameDataForOneRound {
    let preparedSyns: [PreparedSynonym]
    let intrusID: UUID
}

/// struct simple qui contient la forme écrite + la mention qu'il est i'intrus ou non
struct PreparedSynonym:  Identifiable, Hashable{
    let id = UUID()
    let word: String
    let isIntrus: Bool
}

/// sysnonym game view model : instance methods pour le jeu + static methods pour la préparation des données au préalable d'un tour
@Observable
class SynonymGameViewModel{
    var showCorrectLabel: Bool
    var showIncorrectChoice: Bool
    var selectedItem: PreparedSynonym?
    var currentScore: Int
    var currentStreak: Int
    var timeRemaining: TimeInterval
    var timeExpired: Bool
    
    init(
        showCorrectLabel: Bool? = nil,
        showIncorrectChoice: Bool? = nil,
        selectedItem: PreparedSynonym? = nil,
        currentScore: Int? = nil,
        currentStreak: Int? = nil,
        timeRemaining: Int? = nil,
        timeExpired: Bool? = nil
    ) {
        self.showCorrectLabel = false
        self.showIncorrectChoice = false
        self.selectedItem = nil
        self.currentScore = 0
        self.currentStreak = 0
        self.timeRemaining = 0
        self.timeExpired = false
    }
    
    /// update scores, streaks and show labels based on selected item
    func itemSelected(){
        guard let selected = self.selectedItem else { return }
        if selected.isIntrus {
            self.currentScore += 1
            self.currentStreak += 1
            self.showCorrectLabel = true
        } else {
            self.currentStreak = 0
            self.showCorrectLabel = true
            self.showIncorrectChoice = true
        }
    }

    func runTimer(){
        Task{
            self.timeRemaining = 5
            defer { self.timeExpired = true }
            while self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                try? await Task.sleep(for: .seconds(1.0))
            }
        }
    }
    
    static func prepareSynonyms(synList: [String], intrus: String)-> SynonymGameDataForOneRound{
        // version explicite de la création de l'array PreparedSynonyms
        //        var preparedSyns: [PreparedSynonym] = []
        //        for syn in synList{
        //            preparedSyns.append(
        //                PreparedSynonym(word: syn, isIntrus: false)
        //            )
        //        }
        // create same list with trailing closure syntax
        var preparedSyns: [PreparedSynonym] = synList.map { PreparedSynonym(word: $0, isIntrus: false) }
    
        
        let intrusPrepared = PreparedSynonym(word: intrus, isIntrus: true)
        let intrusID = intrusPrepared.id
        preparedSyns.append(intrusPrepared)
        
        return SynonymGameDataForOneRound(
            preparedSyns: preparedSyns.shuffled(),
            intrusID: intrusID
        )
    }
    var timeRemainingString: String {
        Duration.seconds(timeRemaining).formatted(.time(pattern: .minuteSecond(padMinuteToLength: 1)))
    }
}
