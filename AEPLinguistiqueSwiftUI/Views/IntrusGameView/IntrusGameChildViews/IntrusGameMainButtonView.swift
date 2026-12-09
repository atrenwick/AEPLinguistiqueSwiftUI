//
//  IntrusGameMainButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI

struct IntrusGameMainButtonView: View{
    @Environment(IntrusGameViewModel.self) internal var igvm
    
    let prepSyn: PreparedSynonym
    
    // if selected and correct, stop clock
    var body: some View{
        Button {
            igvm.IntrusGameMainButtonOnPress(prepSyn: prepSyn)
            
        } label: {
            IntrusGameMainButtonTextView(prepSyn: prepSyn)
        }
        
        .buttonStyle(.glassProminent)
        .tint(.violet100)
            .padding(20)
            .opacity(!igvm.readTimeExpired() ? 1.0 : 0.6)

            .overlay(alignment: .topTrailing) {
                // overlay to show correct selection
                if  igvm.showCorrectOverlay && prepSyn.isIntrus {
                    IntrusGameMainButtonOverlayView(isCorrect: true)
                }
                // overlay to show incorrect answer
                if igvm.showIncorrectOverlay && !prepSyn.isIntrus {
                    IntrusGameMainButtonOverlayView(isCorrect: false)
                }
            }
    }
}




