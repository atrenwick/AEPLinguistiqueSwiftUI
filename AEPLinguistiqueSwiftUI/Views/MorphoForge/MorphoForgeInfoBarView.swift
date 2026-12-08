//
//  MorphoForgeInfoBarView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-07.
//

import SwiftUI

struct MorphoForgeGameViewInfoBarView: View {
    @Environment(MorphoForgeViewModel.self) var mfvm
    let timerVoffset: CGFloat

    var body: some View{
        /// afficher le score
        HStack{
            VStack{
                Text(String(mfvm.currentScore))
                Text("Score")
            }
            Spacer()
            /// afficher le nombre de réponss correctes consecutives
            VStack{
                Text(String(mfvm.currentStreak))
                Text("Séries")
            }
            Spacer()
            MinuteurProgressView(timerVoffset: timerVoffset)
        }.padding(10)
    }
}
//
#Preview {
    @Previewable @State var mfvm: MorphoForgeViewModel = MorphoForgeViewModel(
    )
    MorphoForgeGameViewInfoBarView(timerVoffset: CGFloat(65)).environment(mfvm)
}
