//
//  MorphoForgeViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-07.
//

import SwiftUI
import Foundation

@Observable
class MorphoForgeViewModel: MinuteurHelper {
    var timerTask: Task<Void, Never>?
    
    
    
    internal var cgfFraction: CGFloat
    internal var currentScore: Int
    internal var currentStreak: Int
    internal var isScoreUptoDate: Bool
    internal var alertMessage: String?
    internal var showTimeup: Bool
    internal var timerGeneration = 0
    internal var isPaused: Bool = false
    internal var timeExpired: Bool = false
    internal var duration: Double = 5.0
    internal var tStep: Double = 0.01
    internal var tRemaining: Double = 0.0
    internal var currentPercentage: Double = 0.0
    internal var showExplanation: Bool

    init(
        cgfFraction: CGFloat? = nil,
        isScoreUptoDate: Bool? = nil,
        currentScore: Int? = nil,
        currentStreak: Int? = nil,
        showExplanation: Bool? = nil,
        showTimeup: Bool? = false,
        timeRemaining: Int? = nil,
        isPaused: Bool? = nil,
        timeExpired: Bool? = nil,
        alertMessage: String? = nil,

    ) {
        self.cgfFraction = .zero
        self.currentScore = 0
        self.isScoreUptoDate = true
        self.currentStreak = 0
        self.showExplanation = false
        self.tRemaining = 0
        self.showTimeup = false
        self.timeExpired = false
        self.isPaused = false
        self.alertMessage = nil
        self.isScoreUptoDate = true
    }
    
}
