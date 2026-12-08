//
//  SynonymsGameModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import Foundation

/// sysnonym game view model : instance methods pour le jeu + static methods pour la préparation des données au préalable d'un tour
@Observable
class SynGameViewModel: MinuteurHelper{

    var level: SynonymLevel
    var timerTask: Task<Void, Never>?
    let devtrue: Bool = false
    let demotrue: Bool = true
    // show-hide bools
    var showCorrectLabel: Bool
    var showIncorrectChoice: Bool
    var showExplanation: Bool
    var showCorrectOverlay: Bool
    var showIncorrectOverlay: Bool
    var showTimeup: Bool = false

    // timer::
    internal var timerGeneration = 0
    internal var isPaused: Bool
    internal var timeExpired: Bool
    var duration: Double = 5.0
    var tStep: Double = 0.01
    internal var tRemaining: Double = 0.0
    internal var currentPercentage: Double = 0.0
    var cgfFraction: CGFloat { CGFloat(currentPercentage) / CGFloat(100)}
//    var timeRemainingString: String

    // scorekeeping + results
    var currentScore: Int
    var currentStreak: Int
    var isScoreUptoDate: Bool = false
    var alertMessage: String?

    // data for the round
    var selectedItem: PreparedSynonym?
    var dataForRound: SynonymGameDataForOneRound
//previ:
    init(
        level: SynonymLevel,
        showCorrectLabel: Bool? = nil,
        showIncorrectChoice: Bool? = nil,
        selectedItem: PreparedSynonym? = nil,
        currentScore: Int? = nil,
        currentStreak: Int? = nil,
        showExplanation: Bool? = nil,
        showTimeup: Bool? = false,
        showCorrectOverlay: Bool? = nil,
        showIncorrectOverlay: Bool? = nil,
        tRemaining: Int? = nil,
        isPaused: Bool? = nil,
        timeExpired: Bool? = nil,
        isScoreUptoDate: Bool? = nil,
        alertMessage: String? = nil,
    ) {
        print("init class SGVM")
        self.level = level
        self.showCorrectLabel = false
        self.showIncorrectChoice = false
        self.selectedItem = nil
        self.currentScore = 0
        self.currentStreak = 0
        self.tRemaining = 0
        self.showTimeup = false
        self.showCorrectOverlay = false
        self.showIncorrectOverlay = false
        self.timeExpired = false
        self.showExplanation = false
        self.isPaused = false
        self.alertMessage = nil
        self.dataForRound = Self.prepareOneSynGameRound(level: level)[0]

        self.showExplanation = false
        self.timerGeneration = 0
        self.duration = 5.0
        self.tStep = 0.01
        self.isScoreUptoDate = true

    }

    var liveData: [SynonymPair] {
        if self.level == .easy {
            return testDataVersion2.filter {$0.level == .easy}
        } else {
            return testDataVersion2
        }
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
    static func prepareOneSynGameRound(level: SynonymLevel, data: [SynonymPair]? = nil) -> [SynonymGameDataForOneRound] {
        // get a random target from the enum
        let candidates: [SynonymTarget]
        if level == .easy {
            candidates = SynonymTarget.allCases.filter {$0.level == .easy}
        } else {
            candidates = SynonymTarget.allCases
        }
        guard let randomPick = candidates.randomElement()
//        guard let randomPick = SynonymTarget.allCases.randomElement()
        else { return []}

        let inputArray: [SynonymPair] = data ?? testDataVersion2
        if let data {
            print("loading from swiftdata: count = \(inputArray.count)")
        } else {
            print("loading from manual")
        }
        
        /// filter array to getSYNPairs for the random pick
        let synList = inputArray
            .filter {$0.syn == randomPick}

        /// get an intrus from the test array
        guard let newIntrus = inputArray
            .filter( {$0.syn != randomPick} ) // remove correct answers
            .filter ( {$0.pos == synList[0].pos} )
            .filter ( {$0.level == synList[0].level } ) // get word of same difficulty level as the target words
            .randomElement() //get a random one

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
        let groupItems: [PreparedSynonym] = dataForRound.preparedSyns.filter {!$0.isIntrus}
        let groupGeneric: String =  groupItems[0].synPair.syn.rawValue
        
        guard dataForRound.preparedSyns.filter({$0.isIntrus}).count == 1 else {return "There was an error"}
        
        let intrus: PreparedSynonym = dataForRound.preparedSyns.filter { $0.isIntrus}[0]
        var intrusSyns: [SynonymPair] = []
        
        if intrus.synPair.pos != .nom {
            intrusSyns = testDataVersion2.filter {$0.syn == intrus.synPair.syn}
        }
        var sentence = formatWordsForExplanation(groupItems.map(\.word))
        
        // build first part of sentence : describe the target group
        if intrus.synPair.pos == .nom {
            sentence += AttributedString(" sont des types de ")
            sentence += bold(groupGeneric)
        } else {
            sentence += AttributedString(" sont synonymes ")
        }
        
        // conjunction to join first part of sent with second
        sentence += AttributedString(" alors que ")
        sentence += bold(intrus.synPair.form)

        // build second part of sentence : describe the intruder
        if intrus.synPair.pos == .nom{
        sentence += AttributedString(" est un type de ")
            sentence += bold(intrus.synPair.syn.rawValue)
        } else {
            sentence += AttributedString(" a pour synonymes ")
            let synList = formatWordsForExplanation(intrusSyns.filter {$0.form != intrus.word}.map(\.form) )
            sentence += synList
        }
        return sentence
    }
    

//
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
    
    //new version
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

    func prepareNextRound(data: [SynonymPair]?)  {
        var newData: [SynonymGameDataForOneRound] = []
        if let data {
            newData.append(contentsOf: SynGameViewModel.prepareOneSynGameRound(level: level, data: data))
        } else {
            newData.append(contentsOf: SynGameViewModel.prepareOneSynGameRound(level: level))
        }
        
        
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
        self.isScoreUptoDate = false
        self.runTimer(getTvalue(data: newData[0]))
    }
    

    //done
    let bootstrapData = prepareSynonyms(synList:
            [
                SynonymPair(pos: .nom, level: .easy, form: "Képi", syn: .hat),
                SynonymPair(pos: .nom, level: .easy, form: "Casquette", syn: .hat),
                SynonymPair(pos: .nom, level: .easy, form: "Haut de forme", syn: .hat)
            ]
        , intrus: SynonymPair(pos: .nom, level: .easy, form: "Botte", syn: .shoe)
    )
    

}
