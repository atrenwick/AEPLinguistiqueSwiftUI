//
//  IntrusGameInfoBarView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI
struct IntrusGameInfoBarView: View {
    @Environment(IntrusGameViewModel.self) internal var igvm
    let timerVoffset: CGFloat

    var body: some View{
        /// afficher le score
        HStack{
            VStack{
                Text(String(igvm.currentScore))
                Text("Score")
            }
            Spacer()
            /// afficher le nombre de réponss correctes consecutives
            VStack{
                Text(String(igvm.currentStreak))
                Text("Série")
            }
            Spacer()
            MinuteurProgressView(timerVoffset: timerVoffset)
        }.padding(10)
    }
}

#Preview{
    @Previewable @State var sgm: IntrusGameViewModel = IntrusGameViewModel(level: .easy)
    IntrusGameInfoBarView(timerVoffset: CGFloat(10) ).environment(sgm)
    
}
