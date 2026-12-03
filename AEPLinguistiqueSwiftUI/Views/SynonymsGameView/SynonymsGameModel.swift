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
struct PreparedSynonym:  Identifiable {
    let id = UUID()
    let word: String
    let isIntrus: Bool
    let synPair: SynonymPair

}
struct SynonymPair {
    let form: String
    let syn: SynonymTarget
    
    var asPersistentSP: PersistedSynonymPair{
        return PersistedSynonymPair(
            form: form,
            targetRawValue: syn.rawValue
        )
    }
}
enum SynonymTarget: String, Identifiable, CaseIterable {
    var id: Self { self }
    case house = "Maison"
    case hat = "Chapeau"
    case shoe = "Chaussure"
    case fruit = "Fruit"
    case crocodylidae = "Crocodylidae"
}

let testDataArray = [
    SynonymPair(form: "Maison", syn: .house),
    SynonymPair(form: "Appartement", syn: .house),
    SynonymPair(form: "Hôtel", syn: .house),

    SynonymPair(form: "Képi", syn: .hat),
    SynonymPair(form: "Casquette", syn: .hat),
    SynonymPair(form: "Haut de forme", syn: .hat),

    SynonymPair(form: "Chaussure", syn: .shoe),
    SynonymPair(form: "Mule", syn: .shoe),
    SynonymPair(form: "Botte", syn: .shoe),

    SynonymPair(form: "Banane", syn: .fruit),
    SynonymPair(form: "Melon", syn: .fruit),
    SynonymPair(form: "Fraise", syn: .fruit),

    SynonymPair(form: "Alligator", syn: .crocodylidae),
    SynonymPair(form: "Caïman", syn: .crocodylidae),
    SynonymPair(form: "Crocodile", syn: .crocodylidae)
]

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
    var showExplanation: Bool
    var showCorrectOverlay: Bool
    var showIncorrectOverlay: Bool
    var isPaused: Bool
    var timeRemainingString: String {
        Duration.seconds(timeRemaining).formatted(.time(pattern: .minuteSecond(padMinuteToLength: 1)))
    }

    init(
        showCorrectLabel: Bool? = nil,
        showIncorrectChoice: Bool? = nil,
        selectedItem: PreparedSynonym? = nil,
        currentScore: Int? = nil,
        currentStreak: Int? = nil,
        showExplanation: Bool? = nil,
        showCorrectOverlay: Bool? = nil,
        showIncorrectOverlay: Bool? = nil,
        timeRemaining: Int? = nil,
        isPaused: Bool? = nil,
        timeExpired: Bool? = nil
    ) {
        self.showCorrectLabel = false
        self.showIncorrectChoice = false
        self.selectedItem = nil
        self.currentScore = 0
        self.currentStreak = 0
        self.timeRemaining = 0
        self.showCorrectOverlay = false
        self.showIncorrectOverlay = false
        self.timeExpired = false
        self.showExplanation = false
        self.isPaused = false
    }
    
    /// update scores, streaks and show labels based on selected item
//    func itemSelected()-> String {
//        guard let selected = self.selectedItem else { return "Internal error"}
//        if timeExpired {
//            return "Temps écoulé…"
//        }
//        else if selected.isIntrus {
//            self.currentScore += 1
//            self.currentStreak += 1
//            self.showCorrectLabel = true
//            return "Correct"
//        } else {
//            self.currentStreak = 0
//            self.showCorrectLabel = true
//            self.showIncorrectChoice = true
//            return "Faux"
//        }
//    }
    private var timerTask: Task<Void, Never>?

    func runTimer(){
        print("pressed")
        timerTask?.cancel() // stop a timer task if there is one
        timerTask = Task{
            defer { self.timeExpired = true }
            print("starting new")
            self.timeRemaining = 5
            self.isPaused = false
            self.timeExpired = false
            while self.timeRemaining > 0 {
                if Task.isCancelled { return }
                
                if !isPaused {
                    self.timeRemaining -= 1
                    print("\(self.timeRemaining)")
                } else {
                    try? await Task.sleep(for: .seconds(0.1))
                    continue
                }
                try? await Task.sleep(for: .seconds(1.0))
                print("wait 1")

            }
        }
    }
    func togglePauseTimer(){
        isPaused.toggle()
    }
    
    func stopTimer(){
        print("Killing timer task")
        timerTask?.cancel()

    }
    static func prepareSynonyms(synList: [SynonymPair], intrus: SynonymPair)-> SynonymGameDataForOneRound{
        // create array with trailing closure syntax
        var preparedSyns: [PreparedSynonym] = synList.map { PreparedSynonym(word: $0.form, isIntrus: false, synPair: $0) }
        
        let intrusPrepared = PreparedSynonym(word: intrus.form, isIntrus: true, synPair: intrus)
        let intrusID = intrusPrepared.id
        preparedSyns.append(intrusPrepared)
        
        return SynonymGameDataForOneRound(
            preparedSyns: preparedSyns.shuffled(),
            intrusID: intrusID
        )
    }
    static func prepareOneSynGameRound() -> [SynonymGameDataForOneRound] {
        //var newIntrus: String = ""
//        print("line136")
        guard let randomPick = SynonymTarget.allCases.randomElement()
        else { return []}
        /// filter array to getSYNPairs for the random pick
        let synList = testDataArray
            .filter {$0.syn == randomPick}
//            .map {$0.form}
//        print("line142")
        /// get an intrus from the test array
        guard let newIntrus = testDataArray.filter( {$0.syn != randomPick} ).randomElement() //.form
        else { return []}
        let dataForRound = SynonymGameViewModel.prepareSynonyms(synList: synList, intrus: newIntrus)
//        print("line136")
        return [dataForRound]
    }
    func bold(_ inputStr: String) -> AttributedString {
        var attribStr = AttributedString(inputStr)
        attribStr.inlinePresentationIntent = .stronglyEmphasized
        return attribStr
    }

    func formatWordsForExplanation(_ words: [String])-> AttributedString {
        var result = AttributedString()
        for (i, word) in words.enumerated(){
            // add , between words except if is last
            if i > 0 {
                result += AttributedString(i == words.count - 1 ? " et " : ", ")
            }
            /// make word bold
            result += bold(word)
        }
        return result
    }


    func explainSynonyms(dataForRound: SynonymGameDataForOneRound)-> AttributedString {
        guard dataForRound.preparedSyns.count >= 3 else { return "Oops, there was an error"}
        let groupItems = dataForRound.preparedSyns.filter {!$0.isIntrus}
        let groupGeneric =  groupItems[0].synPair.syn.rawValue
        
        guard dataForRound.preparedSyns.filter({$0.isIntrus}).count == 1 else {return "There was an error"}
        
        let intrus = dataForRound.preparedSyns.filter { $0.isIntrus}[0]
        
        var sentence = formatWordsForExplanation(groupItems.map(\.word))
        sentence += AttributedString(" sont des types de ")
        sentence += bold(groupGeneric)
        sentence += AttributedString(" alors que ")
        sentence += bold(intrus.synPair.form)
        sentence += AttributedString(" est un type de ")
        sentence += bold(intrus.synPair.syn.rawValue)

        return sentence
    }
    
    func synGameMainButtonOnPress(prepSyn: PreparedSynonym) -> String {
        /// nice simple names
        let selectedItem: PreparedSynonym = prepSyn
        let messageToReturn: String
        self.isPaused = true
        // if time is up, say so in message
        if timeExpired {
            setIncorrectChoiceValues()
            messageToReturn = "Temps écoulé…"
        }

        else if selectedItem.isIntrus{
            //success case : show correct label
            self.showCorrectLabel = true
            self.showCorrectOverlay = true
            self.currentScore += 1
            self.currentStreak += 1
            messageToReturn = "Correct"

        } else {
            // fail case ::
            setIncorrectChoiceValues()
            return "Faux"

        }
        // return message to show in view
        return messageToReturn
    }
    
    func setIncorrectChoiceValues(){
        self.currentStreak = 0
        self.showCorrectLabel = true
        self.showIncorrectChoice = true
        self.showExplanation = true
        self.showIncorrectOverlay = true
    }

    let bootstrapData = prepareSynonyms(synList:
            [
                SynonymPair(form: "Képi", syn: .hat),
                SynonymPair(form: "Casquette", syn: .hat),
                SynonymPair(form: "Haut de forme", syn: .hat)
            ]
        , intrus: SynonymPair(form: "Botte", syn: .shoe)
    )
    
    
}
