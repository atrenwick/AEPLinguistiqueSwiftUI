//
//  FlashcardViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 03/12/2026.
//

import SwiftUI
import AVFoundation

@Observable
class FlashcardViewModel: NSObject, AVSpeechSynthesizerDelegate {
    

    // Gestion de la session

    var currentCard = 0
    var isSessionFinished = false

    var answers: [Bool?] = Array(repeating: nil, count: 5)

    var flashcardWords = Array(flashcardData.shuffled().prefix(5))

    var totalCards: Int {
        return flashcardWords.count
    }

    var currentWord: MotClass {
        return flashcardWords[currentCard]
    }

    // État de la carte

    var isFlipped = false
    var showHint = false
    var isSpeaking = false

    private let synthesizer = AVSpeechSynthesizer()
    override init() {
        super.init()
        synthesizer.delegate = self
    }

    nonisolated func speechSynthesizer(
        _ speech: AVSpeechSynthesizer,
        didFinish utterance: AVSpeechUtterance
    ) {
        DispatchQueue.main.async {
            self.isSpeaking = false
        }
    }

    // Calcul des résultats

    var knownWordsCount: Int {
        var count = 0

        for answer in answers {
            if answer == true {
                count += 1
            }
        }

        return count
    }

    var reviewWordsCount: Int {
        return totalCards - knownWordsCount
    }

    var wordsToReview: [MotClass] {
        var words: [MotClass] = []

        for index in 0..<totalCards {
            if answers[index] != true {
                words.append(flashcardWords[index])
            }
        }

        return words
    }

    // Nouvelle session

    func restartSession() {
        flashcardWords = Array(flashcardData.shuffled().prefix(5))
        answers = Array(repeating: nil, count: 5)
        currentCard = 0
        isSessionFinished = false
        isFlipped = false
        showHint = false
        isSpeaking = false
        synthesizer.stopSpeaking(at: .immediate)
    }

    // Lecture audio

    func playAudio() {
        isSpeaking.toggle()

        if isSpeaking {
            let utterance = AVSpeechUtterance(string: currentWord.formeDico)

            utterance.voice = AVSpeechSynthesisVoice.speechVoices()
                .first { $0.language == "fr-FR" && $0.quality == .premium }
                ?? AVSpeechSynthesisVoice.speechVoices()
                .first { $0.language == "fr-FR" && $0.quality == .enhanced }
                ?? AVSpeechSynthesisVoice(language: "fr-FR")

            utterance.rate = 0.45
            utterance.pitchMultiplier = 1.0

           

            synthesizer.speak(utterance)

        } else {
            synthesizer.stopSpeaking(at: .immediate)
        }
    }
    // Passage à la carte suivante

    func nextCard() {
        isFlipped = false
        showHint = false
        isSpeaking = false
        synthesizer.stopSpeaking(at: .immediate)

        if currentCard < totalCards - 1 {
            currentCard += 1
        } else {
            isSessionFinished = true
        }
    }
}
