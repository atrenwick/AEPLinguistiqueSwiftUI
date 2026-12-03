//
//  SynonymesView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI
struct SynonymsInfoBarView: View {
    @Environment(SynonymGameViewModel.self) internal var sgvm
    var body: some View{
        /// afficher le score
        HStack{
            VStack{
                Text(String(sgvm.currentScore))
                Text("Score")
            }
            Spacer()
            /// afficher le nombre de réponss correctes consecutives
            VStack{
                Text(String(sgvm.currentStreak))
                Text("Streak")
            }
            Spacer()
            VStack{
                // afficher le temps qui reste
                Text(sgvm.timeRemainingString)
                Text("Time")
            }
        }.padding(10)
    }
}
