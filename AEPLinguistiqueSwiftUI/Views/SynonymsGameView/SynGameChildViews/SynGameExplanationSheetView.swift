//
//  SynExplanationView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.

import SwiftUI

struct SynGameExplanationSheetView: View {
    @Environment(SynGameViewModel.self) internal var sgvm
    let dataForRound: SynonymGameDataForOneRound

    let paddingNum : CGFloat = 14.0
    var body: some View{
        VStack(alignment: .leading){
            Text("Explication")
                .fontWeight(.semibold)
                .font(.system(size: 24))
                .padding(.top, 16)
                .padding(.bottom, 16)
            Text(sgvm.explainSynonyms(dataForRound: dataForRound))
            
        }
        .padding(.horizontal, paddingNum)
        Spacer()
//        Button{
//            paddingNum += 1.0
//            print("Padding num = \(paddingNum)")
//        } label: {
//            Text("+1")
//        }.buttonStyle(.borderedProminent)
//        Button{
//            paddingNum -= 1.0
//            print("Padding num = \(paddingNum)")
//
//        } label: {
//            Text("-1")
//        }.buttonStyle(.borderedProminent)

    }
}
