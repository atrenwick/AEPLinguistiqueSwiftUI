//
//  SynGameMainButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//
import SwiftUI

struct SynGameMainButtonView: View{
    let prepSyn: PreparedSynonym
    @Binding var sgvm: SynonymGameViewModel
        @State var timeRemaining: Int = 10
        @State var selectedItem: PreparedSynonym?
        @State var showCorrectLabel: Bool = false
        @State var showIncorrectChoice: Bool = false

    var body: some View{
        Button {
            selectedItem = prepSyn
            if let selectedItem {
                if selectedItem.isIntrus{
                    print("Success")
                    showCorrectLabel = true
                } else {
                    print("Fail")
                    if selectedItem == prepSyn {
                        showIncorrectChoice = true
                    }
                    showCorrectLabel = true
                }
            }
            sgvm.itemSelected()
        } label: {
            Text(prepSyn.word)
                .fontWeight(.bold)
                .font(.system(size: 18))
                .padding(.horizontal, 20)
                .padding(.vertical, 30)
                .frame(maxWidth:  .infinity)
        }.buttonStyle(.borderedProminent)
            .padding(20)
        
        // overlay to show incorrect selection
        .overlay(alignment: .topTrailing) {
            if  showIncorrectChoice && !prepSyn.isIntrus  {
                SynonymLabelOverlayView(isCorrect: false)
            }
        }
        // overlay to show correct answer
            .overlay(alignment: .topTrailing) {
                if showCorrectLabel && prepSyn.isIntrus {
                    SynonymLabelOverlayView(isCorrect: true)
                }
            }
    }
}
