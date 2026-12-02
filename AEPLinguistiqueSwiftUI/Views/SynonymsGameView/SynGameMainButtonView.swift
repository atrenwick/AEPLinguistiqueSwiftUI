//
//  SynGameMainButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//
import SwiftUI

struct SynGameMainButtonView: View{
    @Environment(SynonymGameViewModel.self) internal var sgvm
    let prepSyn: PreparedSynonym
    @State var message: String = ""
    
    
    var body: some View{
        Button {
            message = sgvm.synGameMainButtonOnPress(prepSyn: prepSyn)
            print(message)
        } label: {
            SynGameMainButtonTextView(prepSyn: prepSyn)
        }.buttonStyle(.borderedProminent)
            .padding(20)
            .disabled(sgvm.timeExpired)
        //TODO: not full discolour on disable

            // overlay to show incorrect selection
            .overlay(alignment: .topTrailing) {
                if  sgvm.showCorrectOverlay && prepSyn.isIntrus {
                    SynonymLabelOverlayView(isCorrect: true)
                }
            }
            // overlay to show correct answer
            .overlay(alignment: .topTrailing) {
                if sgvm.showIncorrectOverlay && !prepSyn.isIntrus {
                    SynonymLabelOverlayView(isCorrect: false)
                }
            }
    }
}

