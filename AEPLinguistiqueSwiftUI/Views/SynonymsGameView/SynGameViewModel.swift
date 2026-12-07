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
    // show-hide bools
    var showCorrectLabel: Bool
    var showIncorrectChoice: Bool
    var showExplanation: Bool
    var showCorrectOverlay: Bool
    var showIncorrectOverlay: Bool
    var showTimeup: Bool = false

    // timer::
    private var timerGeneration = 0
    private var isPaused: Bool
    private var timeExpired: Bool
    var duration: Double = 5.0
    var tStep: Double = 0.01
    private var tRemaining: Double = 0.0
    private var currentPercentage: Double = 0.0
    var cgfFraction: CGFloat { CGFloat(currentPercentage) / CGFloat(100)}
    var timeRemainingString: String {
        let tidyValue = tRemaining > 0 ? tRemaining : 0
        return Duration.seconds(tidyValue).formatted(
            .units(allowed: [.seconds], width: .narrow, fractionalPart: .show(length: 2))
        )
    }

    // scorekeeping + results
    var currentScore: Int
    var currentStreak: Int
    var isScoreUptoDate: Bool = false
    var alertMessage: String?

    // data for the round
    var selectedItem: PreparedSynonym?
    var dataForRound: SynonymGameDataForOneRound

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
        dataForRound: SynonymGameDataForOneRound = SynGameViewModel.prepareOneSynGameRound()[0]
    ) {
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
        self.dataForRound = dataForRound
    }
    
    private var timerTask: Task<Void, Never>?

    
    func runTimer(_ duration: Int){
        stopTimer() // stop a timer if one is running
        timerTask?.cancel() // stop a timer task if there is one
        timerGeneration += 1
        self.duration = Double(duration)
        let myGeneration = timerGeneration
        self.tRemaining = self.duration
        timerTask = Task { [weak self] in
            while let self, !Task.isCancelled {
                do { try await Task.sleep(for: .seconds(self.tStep)) }
                catch { return }          // cancelled: exit, don't continue
                
                // Re-check after waking: only the current generation may act.
                guard !Task.isCancelled, self.timerGeneration == myGeneration else { return }
                
                updateTime()
                if self.tRemaining <= 0 {
                    self.timeExpired = true
                    return
                }
            }
        }
    }
    
//    func runTimerv1(){
//        print("pressed")
//        stopTimer() //
//        timerTask?.cancel() // stop a timer task if there is one
//        timerGeneration += 1
//        let myGeneration = timerGeneration
//        timeRemaining = 5
//
//        timerTask = Task { [weak self] in
//            while let self, !Task.isCancelled {
//                do { try await Task.sleep(for: .seconds(1)) }
//                catch { return }          // cancelled: exit, don't continue
//
//                // Re-check after waking: only the current generation may act.
//                guard !Task.isCancelled, self.timerGeneration == myGeneration else { return }
//
//                self.timeRemaining -= 1
//                if self.timeRemaining <= 0 {
//                    self.timeExpired = true
//                    self.showTimeup = true
//                    return
//                }
//            }
//        }
////        timeExpired = true
//    }
    func updatePercentage() {
        let inputT = tRemaining
        let newT = inputT - tStep
        let newFraction = Double(newT) / Double(duration)
        let newPercentComplete = newFraction * 100
        let percentRemaining = 100 - newPercentComplete
        currentPercentage = percentRemaining.rounded()
    }
    
    func updateTime(){
        self.tRemaining -= self.tStep
    }
    
    func readtRemaining()-> TimeInterval{
        self.tRemaining
    }
    
    func readTimeExpired()-> Bool {
        self.timeExpired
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
    static func prepareOneSynGameRound(data: [SynonymPair]? = nil) -> [SynonymGameDataForOneRound] {
        // get a random target from the enum
        guard let randomPick = SynonymTarget.allCases.randomElement()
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
//    static func prepareOneSynGameRoundDataV1() -> [SynonymGameDataForOneRound] {
//        guard let randomPick = SynonymTarget.allCases.randomElement()
//        else { return []}
//        print("random pick ==\(randomPick)")
//        /// filter array to getSYNPairs for the random pick
//        let synList = testDataVersion2
//            .filter {$0.syn == randomPick}
//        let targetPOS = synList[0].pos
//        let targetLevel = synList[0].level
//        print("synlist == \(synList)")
//        /// get an intrus from the test array
//        guard let newIntrus = testDataVersion2
//            .filter( {$0.syn != randomPick} )
//            .filter( {$0.pos == synList[0].pos})
//            .filter( {$0.level == synList[0].level})
//            .randomElement() //.form
//        else { return []}
//
//        let dataForRound = SynGameViewModel.prepareSynonyms(synList: synList, intrus: newIntrus)
//
//        return [dataForRound]
//
//
//    }

        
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
        if intrus.synPair.pos == .nom {
            sentence += AttributedString(" sont des types de ")
            sentence += bold(groupGeneric)
        } else {
            sentence += AttributedString(" sont synonymes ")
        }
        sentence += AttributedString(" alors que ")
        sentence += bold(intrus.synPair.form)

        if intrus.synPair.pos == .nom{
        sentence += AttributedString(" est un type de ")
            sentence += bold(intrus.synPair.syn.rawValue)
        } else {
            sentence += AttributedString(" a pour synonymes ")
            var synList = formatWordsForExplanation(intrusSyns.map(\.form) )
            sentence += synList
        }
        return sentence
    }
    
//    // reacto to user selection of one of the main buttons
//    func synGameMainButtonOnPressV1(prepSyn: PreparedSynonym) {
//        let selectedItem: PreparedSynonym = prepSyn
//        let messageToReturn: String?
//        self.isPaused = true
//        stopTimer()
//        // if time is up, say so in message
//        if timeExpired {
//            isScoreUptoDate = true
//            setIncorrectChoiceValues()
//            messageToReturn = "Temps écoulé…"
//        }
//        // time is not up, so evaluate whether correct target identified
//        else if selectedItem.isIntrus && !isScoreUptoDate {
//            //success case : show correct label and toggle bool to stop multiple score updates
//            self.showCorrectLabel = true
//            self.showCorrectOverlay = true
//            self.currentScore += 1
//            self.currentStreak += 1
//            messageToReturn = nil
//            isScoreUptoDate = true
//
//        } else {
//            // fail case :: incorrect choice made
//            setIncorrectChoiceValues()
//            messageToReturn = nil
//
//        }
//        // return message to show in view
//        self.alertMessage = messageToReturn
//    }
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
    
        //old
//    func setIncorrectChoiceValues(){
//        self.currentStreak = 0
//        self.showCorrectLabel = true
//        self.showIncorrectChoice = true
//        self.showExplanation = true
//        self.isScoreUptoDate = true
////        self.showIncorrectOverlay = true
//    }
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
            newData.append(contentsOf: SynGameViewModel.prepareOneSynGameRound(data: data))
        } else {
            newData.append(contentsOf: SynGameViewModel.prepareOneSynGameRound())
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
    //    func prepareNextRoundOld()  {
//        let newData = SynGameViewModel.prepareOneSynGameRoundData()
//        if newData.isEmpty {
//            self.dataForRound = self.bootstrapData
//        } else {
//            self.dataForRound = newData[0]
//        }
//
//        self.showIncorrectChoice = false
//        self.showCorrectLabel = false
//        self.showExplanation = false
//        self.showCorrectOverlay = false
//        self.showIncorrectOverlay = false
//        self.stopTimer()
//        print("timer stopped")
//        self.timeExpired = false
////        self.isScoreUptoDate = false
//        self.runTimer()
//        self.isScoreUptoDate = false
//    }

    //done
    let bootstrapData = prepareSynonyms(synList:
            [
                SynonymPair(pos: .nom, level: .easy, form: "Képi", syn: .hat),
                SynonymPair(pos: .nom, level: .easy, form: "Casquette", syn: .hat),
                SynonymPair(pos: .nom, level: .easy, form: "Haut de forme", syn: .hat)
            ]
        , intrus: SynonymPair(pos: .nom, level: .easy, form: "Botte", syn: .shoe)
    )
    
    //done
    func waitToHideTimeup() async {
        
        do {
            try await Task.sleep(for: .seconds(2))
            showTimeup = false
        } catch {
            return
        }

    }

    func getTvalue(data: SynonymGameDataForOneRound)-> Int {
        if data.preparedSyns[0].synPair.level == .easy {
            return 5
        } else {
            return 10
        }
    }

}
