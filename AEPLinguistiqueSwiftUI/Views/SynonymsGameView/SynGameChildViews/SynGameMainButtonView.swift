//
//  SynGameMainButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI

struct SynGameMainButtonView: View{
    @Environment(SynGameViewModel.self) internal var sgvm
    
    let prepSyn: PreparedSynonym
    
    // if selected and correct, stop clock
    var body: some View{
        Button {
            sgvm.synGameMainButtonOnPress(prepSyn: prepSyn)
            
        } label: {
            SynGameMainButtonTextView(prepSyn: prepSyn)
        }.buttonStyle(.borderedProminent)
            .padding(20)
            .opacity(!sgvm.timeExpired ? 1.0 : 0.6)

            .overlay(alignment: .topTrailing) {
                // overlay to show incorrect selection
                if  sgvm.showCorrectOverlay && prepSyn.isIntrus {
                    SynGameMainButtonOverlayView(isCorrect: true)
                }
                // overlay to show correct answer
                if sgvm.showIncorrectOverlay && !prepSyn.isIntrus {
                    SynGameMainButtonOverlayView(isCorrect: false)
                }
            }
    }
}
