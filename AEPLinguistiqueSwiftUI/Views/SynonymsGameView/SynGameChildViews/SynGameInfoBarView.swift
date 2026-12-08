//
//  SynGameInfoBarView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI
struct SynGameInfoBarView: View {
    @Environment(SynGameViewModel.self) internal var sgvm
    let timerVoffset: CGFloat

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
                Text("Série")
            }
            Spacer()
            MinuteurProgressView(timerVoffset: timerVoffset)
        }.padding(10)
    }
}

#Preview{
    @Previewable @State var sgm: SynGameViewModel = SynGameViewModel(level: .easy)
    SynGameInfoBarView(timerVoffset: CGFloat(10) ).environment(sgm)
    
}
