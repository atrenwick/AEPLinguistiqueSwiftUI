//
//  SynExplanationView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.

import SwiftUI

struct SynExplanationView: View {
    @Environment(SynonymGameViewModel.self) internal var sgvm

    let dataForRound: SynonymGameDataForOneRound
    var explanation: AttributedString {
        sgvm.explainSynonyms(dataForRound: dataForRound)
    }
    var body: some View{
        VStack(alignment: .leading){
            Text("Explication")
                .fontWeight(.semibold)
                .font(.system(size: 24))
            Text(explanation)
        }
    }
}
