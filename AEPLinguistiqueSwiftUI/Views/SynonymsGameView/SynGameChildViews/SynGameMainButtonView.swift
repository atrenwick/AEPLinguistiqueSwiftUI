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
        }
        
        .buttonStyle(.glassProminent)
        .tint(.violet100)
            .padding(20)
            .opacity(!sgvm.readTimeExpired() ? 1.0 : 0.6)

            .overlay(alignment: .topTrailing) {
                // overlay to show correct selection
                if  sgvm.showCorrectOverlay && prepSyn.isIntrus {
                    SynGameMainButtonOverlayView(isCorrect: true)
                }
                // overlay to show incorrect answer
                if sgvm.showIncorrectOverlay && !prepSyn.isIntrus {
                    SynGameMainButtonOverlayView(isCorrect: false)
                }
            }
    }
}




