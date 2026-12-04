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
                    self.showTimeup = true
                    return
                }
            }
        }
//        timeExpired = true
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
        print(preparedSyns)
        return SynonymGameDataForOneRound(
            preparedSyns: preparedSyns.shuffled(),
            intrusID: intrusID
        )
    }
    static func prepareOneSynGameRoundData() -> [SynonymGameDataForOneRound] {
        guard let randomPick = SynonymTarget.allCases.randomElement()
        else { return []}
        print("random pick ==\(randomPick)")
        /// filter array to getSYNPairs for the random pick
        let synList = testDataVersion2
            .filter {$0.syn == randomPick}
        let targetPOS = synList[0].pos
        let targetLevel = synList[0].level
        print("synlist == \(synList)")
        /// get an intrus from the test array
        guard let newIntrus = testDataVersion2
            .filter( {$0.syn != randomPick} )
            .filter( {$0.pos == synList[0].pos})
            .filter( {$0.level == synList[0].level})
            .randomElement() //.form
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
        print("###########################   main button press")
        let selectedItem: PreparedSynonym = prepSyn
        print(" time expired=\(timeExpired) calling pause")
        let messageToReturn: String?
        self.isPaused = true
        print("score is up to date == \(self.isScoreUptoDate ) ")

        print("setting pause : self.ispaused == \(self.isPaused ) ")
        print(" time expired=\(timeExpired) after doing pause")
        stopTimer()
        print("timer stopped : time expired=\(timeExpired)")
        // if time is up, say so in message
        if timeExpired {
            showTimeup = true
            isScoreUptoDate = true
            setIncorrectChoiceValues()
            messageToReturn = "Temps écoulé…"
            // --- DEBUG PRINT ---
            print("Time up : showtime=\(showTimeup) : scoreUptodate: \(isScoreUptoDate)")
        }

        else if selectedItem.isIntrus  {
            //success case : show correct label
            self.showCorrectLabel = true
            self.showCorrectOverlay = true
            self.showIncorrectOverlay = false
            if !isScoreUptoDate {
                self.currentScore += 1
                self.currentStreak += 1
                isScoreUptoDate = true
            }
            messageToReturn = nil
            // --- DEBUG PRINT ---
                       print("showCorrectLabel = \(self.showCorrectLabel), showCorrectOverlay = \(self.showCorrectOverlay), showIncorrectOverlay = \(self.showIncorrectOverlay), currentScore = \(self.currentScore), currentStreak = \(self.currentStreak), messageToReturn = \(String(describing: messageToReturn)), isScoreUptoDate = \(self.isScoreUptoDate)")

        } else {
            // fail case ::
            setIncorrectChoiceValues()
            messageToReturn = nil
            print("In fail case, calling speciifc setter, message to return = nil")

        }
        // return message to show in view
        self.alertMessage = messageToReturn
        print(messageToReturn ?? "nil")
    }
    
    func setIncorrectChoiceValues(){
        if !isScoreUptoDate{
            self.currentStreak = 0
        }
        self.showCorrectLabel = true
        self.showIncorrectChoice = true
        self.showExplanation = true
//        self.isScoreUptoDate = true
        self.showIncorrectOverlay = true
        // --- DEBUG PRINT ---
        print("showCorrectLabel = \(self.showCorrectLabel), showCorrectOverlay = \(self.showCorrectOverlay), showIncorrectOverlay = \(self.showIncorrectOverlay), currentScore = \(self.currentScore), currentStreak = \(self.currentStreak),  isScoreUptoDate = \(self.isScoreUptoDate), showIncorrectChoice= \(self.showIncorrectChoice)")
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
        self.isScoreUptoDate = false
    }

    let bootstrapData = prepareSynonyms(synList:
            [
                SynonymPair(pos: .nom, level: .easy, form: "Képi", syn: .hat),
                SynonymPair(pos: .nom, level: .easy, form: "Casquette", syn: .hat),
                SynonymPair(pos: .nom, level: .easy, form: "Haut de forme", syn: .hat)
            ]
        , intrus: SynonymPair(pos: .nom, level: .easy, form: "Botte", syn: .shoe)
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
