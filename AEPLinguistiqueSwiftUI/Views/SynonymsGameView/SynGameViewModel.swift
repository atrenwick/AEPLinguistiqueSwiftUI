//
//  SynonymsGameModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import Foundation

/// sysnonym game view model : instance methods pour le jeu + static methods pour la préparation des données au préalable d'un tour
@Observable
class SynGameViewModel{
    var showCorrectLabel: Bool
    var showIncorrectChoice: Bool
    var selectedItem: PreparedSynonym?
    var currentScore: Int
    var currentStreak: Int
    var timeRemaining: TimeInterval
    var timeExpired: Bool
    var isScoreUptoDate: Bool = false
    var showExplanation: Bool
    var showCorrectOverlay: Bool
    var showTimeup: Bool = false
    var showIncorrectOverlay: Bool
    var isPaused: Bool
    var alertMessage: String?
    var dataForRound: SynonymGameDataForOneRound
    private var timerGeneration = 0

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
        showTimeup: Bool? = false,
        showCorrectOverlay: Bool? = nil,
        showIncorrectOverlay: Bool? = nil,
        timeRemaining: Int? = nil,
        isPaused: Bool? = nil,
        timeExpired: Bool? = nil,
        alertMessage: String? = nil,
        dataForRound: SynonymGameDataForOneRound = SynGameViewModel.prepareOneSynGameRoundData()[0]
    ) {
        self.showCorrectLabel = false
        self.showIncorrectChoice = false
        self.selectedItem = nil
        self.currentScore = 0
        self.currentStreak = 0
        self.timeRemaining = 0
        self.showTimeup = false
        self.showCorrectOverlay = false
        self.showIncorrectOverlay = false
        self.timeExpired = false
        self.showExplanation = false
        self.isPaused = false
        self.alertMessage = nil
        self.dataForRound = dataForRound
    }
    
    private var timerTask: Task<Void, Never>?

    
    func runTimer(){
        print("pressed")
        stopTimer() //
        timerTask?.cancel() // stop a timer task if there is one
        timerGeneration += 1
        let myGeneration = timerGeneration
        timeRemaining = 5

        timerTask = Task { [weak self] in
            while let self, !Task.isCancelled {
                do { try await Task.sleep(for: .seconds(1)) }
                catch { return }          // cancelled: exit, don't continue
                
                // Re-check after waking: only the current generation may act.
                guard !Task.isCancelled, self.timerGeneration == myGeneration else { return }
                
                self.timeRemaining -= 1
                if self.timeRemaining <= 0 {
                    self.timeExpired = true
                    return
                }
            }
        }
        timeExpired = true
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
    static func prepareOneSynGameRoundData() -> [SynonymGameDataForOneRound] {
        guard let randomPick = SynonymTarget.allCases.randomElement()
        else { return []}
        /// filter array to getSYNPairs for the random pick
        let synList = testDataArray
            .filter {$0.syn == randomPick}

        /// get an intrus from the test array
        guard let newIntrus = testDataArray.filter( {$0.syn != randomPick} ).randomElement() //.form
        else { return []}
        let dataForRound = SynGameViewModel.prepareSynonyms(synList: synList, intrus: newIntrus)
        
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
    
    func synGameMainButtonOnPress(prepSyn: PreparedSynonym) {
        /// nice simple names
        let selectedItem: PreparedSynonym = prepSyn
        let messageToReturn: String?
        self.isPaused = true
        stopTimer()
        // if time is up, say so in message
        if timeExpired {
            showTimeup = true
            isScoreUptoDate = true
            setIncorrectChoiceValues()
            messageToReturn = "Temps écoulé…"
        }

        else if selectedItem.isIntrus && !isScoreUptoDate {
            //success case : show correct label
            self.showCorrectLabel = true
            self.showCorrectOverlay = true
            self.showIncorrectOverlay = false
            self.currentScore += 1
            self.currentStreak += 1
            messageToReturn = nil
            isScoreUptoDate = true

        } else {
            // fail case ::
            setIncorrectChoiceValues()
            messageToReturn = nil

        }
        // return message to show in view
        self.alertMessage = messageToReturn
        print(messageToReturn ?? "nil")
    }
    
    func setIncorrectChoiceValues(){
        self.currentStreak = 0
        self.showCorrectLabel = true
        self.showIncorrectChoice = true
        self.showExplanation = true
//        self.isScoreUptoDate = true
        self.showIncorrectOverlay = true
    }
    func prepareNextRound()  {
        let newData = SynGameViewModel.prepareOneSynGameRoundData()
        if newData.isEmpty {
            self.dataForRound = self.bootstrapData
        } else {
            self.dataForRound = newData[0]
        }
        
        self.showIncorrectChoice = false
        self.showCorrectLabel = false
        self.showExplanation = false
        self.showCorrectOverlay = false
        self.showIncorrectOverlay = false
        self.stopTimer()
        print("timer stopped")
        self.timeExpired = false
//        self.isScoreUptoDate = false
        self.runTimer()
    }

    let bootstrapData = prepareSynonyms(synList:
            [
                SynonymPair(form: "Képi", syn: .hat),
                SynonymPair(form: "Casquette", syn: .hat),
                SynonymPair(form: "Haut de forme", syn: .hat)
            ]
        , intrus: SynonymPair(form: "Botte", syn: .shoe)
    )
    
    func waitToHideTimeup() async {
        
        do {
            try await Task.sleep(for: .seconds(2))
            showTimeup = false
        } catch {
            return
        }

    }

}
