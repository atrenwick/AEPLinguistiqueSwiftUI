//
//  SynonymsGameModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import Foundation

struct SynonymGameDataForOneRound {
    let preparedSyns: [PreparedSynonym]
    let intrusID: UUID
}
struct PreparedSynonym:  Identifiable, Hashable{
    let id = UUID()
    let word: String
    let isIntrus: Bool
}

class SynonymGameViewModel{
    var showCorrectLabel: Bool
    var showIncorrectChoice: Bool
    var selecteditem: PreparedSynonym?
    var currentScore: Int
    var currentStreak: Int
    var timeRemaining: String
    
    init(
        showCorrectLabel: Bool? = nil,
        showIncorrectChoice: Bool? = nil,
        selecteditem: PreparedSynonym? = nil,
        currentScore: Int? = nil,
        currentStreak: Int? = nil,
        timeRemaining: String? = nil
    ) {
        self.showCorrectLabel = false
        self.showIncorrectChoice = false
        self.selecteditem = nil
        self.currentScore = 0
        self.currentStreak = 0
        self.timeRemaining = "0"
    }
    func itemSelected(){
        guard let selected = self.selecteditem else { return }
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

    static func prepareSynonyms(synList: [String], intrus: String)-> SynonymGameDataForOneRound{
        var preparedSyns: [PreparedSynonym] = []
        for syn in synList{
            preparedSyns.append(
                PreparedSynonym(word: syn, isIntrus: false)
            )
        }
        
        let intrusPrepared = PreparedSynonym(word: intrus, isIntrus: true)
        let intrusID = intrusPrepared.id
        preparedSyns.append(intrusPrepared)
        
        return SynonymGameDataForOneRound(
            preparedSyns: preparedSyns.shuffled(),
            intrusID: intrusID
        )
    }
}
