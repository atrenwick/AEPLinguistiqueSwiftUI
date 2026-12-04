//
//  SynExplanationView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.

import SwiftUI

struct SynGameExplanationSheetView: View {
    @Environment(SynGameViewModel.self) internal var sgvm
    let dataForRound: SynonymGameDataForOneRound

    var body: some View{
        VStack(alignment: .leading){
            Text("Explication")
                .fontWeight(.semibold)
                .font(.system(size: 24))
            Text(sgvm.explainSynonyms(dataForRound: dataForRound))
        }
    }
}
