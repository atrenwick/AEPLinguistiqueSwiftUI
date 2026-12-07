//
//  MorphoForgeGameView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-07.
//


import SwiftUI

struct MorphoForgeGameView: View {
    @State private var mfmv = MorphoForgeViewModel()

    let testDataM = ["dé", "mé", "ible"]
    let coreString = "content"
    
    var body: some View {
        VStack{
            MorphoForgeGameViewInfoBarView(timerVoffset: CGFloat(65))
            
            HStack{
                ForEach(testDataM, id: \.self){ morph in
                    MorphoForgeChevronView(thisString: morph, isTarget: false)
                }
                .frame(width: 100)
            }
            .frame(maxWidth: 400)
            Text("Former le contraire")
            MorphoForgeChevronView(thisString: coreString, isTarget: true)
            
        }
        .environment(mfmv)
    }
}

#Preview {
    MorphoForgeGameView()
}
