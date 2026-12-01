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
    @State var message: String?

    var body: some View{
        Button {
            sgvm.selectedItem = prepSyn
            if let selectedItem = sgvm.selectedItem {
                if selectedItem.isIntrus{
                    print("Success")
                    sgvm.showCorrectLabel = true
                } else {
                    print("Fail")
                    if selectedItem.id == prepSyn.id {
                        sgvm.showIncorrectChoice = true
                    }
                    sgvm.showCorrectLabel = true
                }
            }
            message = sgvm.itemSelected()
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
            if  sgvm.showIncorrectChoice && !prepSyn.isIntrus  {
                SynonymLabelOverlayView(isCorrect: false)
            }
        }
        // overlay to show correct answer
            .overlay(alignment: .topTrailing) {
                if sgvm.showCorrectLabel && prepSyn.isIntrus {
                    SynonymLabelOverlayView(isCorrect: true)
                }
            }
    }
}
