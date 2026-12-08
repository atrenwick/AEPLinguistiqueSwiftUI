//
//  MinuteurHelperProtocol.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-07.
//

import Foundation
protocol MinuteurHelper: AnyObject {
    var tRemaining: TimeInterval {get set }
    var tStep: TimeInterval {get }
    var timeExpired: Bool {get set }
    var isPaused: Bool { get set }
    var duration: TimeInterval {get set }
    var currentPercentage: Double { get set }
    var cgfFraction: CGFloat { get }
//    var timeRemainingString: String { get set }
    var timerTask: Task<Void, Never>? {get set }
    var timerGeneration: Int { get set }
    var showTimeup: Bool { get set }

}

extension MinuteurHelper{
    
    var timeRemainingString: String {
        let tidyValue = tRemaining > 0 ? tRemaining : 0
        return Duration.seconds(tidyValue).formatted(
            .units(allowed: [.seconds], width: .narrow, fractionalPart: .show(length: 2))
        )
    }
    //
    var cgfFraction: CGFloat { CGFloat(currentPercentage) / CGFloat(100)}
    func updateTime(){
        self.tRemaining -= self.tStep
    }
    func togglePauseTimer(){
        isPaused.toggle()
    }
    //
    func readtRemaining()-> TimeInterval{
        self.tRemaining
    }
    //
    func readTimeExpired()-> Bool {
        self.timeExpired
    }
    //
    func updatePercentage() {
        let inputT = tRemaining
        let newT = inputT - tStep
        let newFraction = Double(newT) / Double(duration)
        let newPercentComplete = newFraction * 100
        let percentRemaining = 100 - newPercentComplete
        currentPercentage = percentRemaining.rounded()
    }

    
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
        
    func stopTimer(){
        print("Killing timer task")
        timerTask?.cancel()

    }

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
