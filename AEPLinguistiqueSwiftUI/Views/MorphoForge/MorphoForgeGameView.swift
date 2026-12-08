//
//  MorphoForgeGameView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-07.
//


import SwiftUI

struct MorphoForgeGameView: View {
    @State private var mfmv = MorphoForgeViewModel()
    let testDataM = ["dé", "mé", "in"]
    let coreString = "content"
    @State private var leftFrame: CGRect = CGRect.zero
    @State private var rightFrame: CGRect = CGRect.zero
    @State var currOffset: CGSize = .zero
    @State var savedOffset: CGSize = CGSize.zero

    var body: some View {
        VStack{
            MorphoForgeGameViewInfoBarView(timerVoffset: CGFloat(65))
                    
            Spacer()
            
            Text("Former le contraire")
                .font(.system(size: 36))
                .padding(.bottom, 40)
            Spacer()
            Spacer()
            ZStack{

                RoundedRectangle(cornerRadius: 24)
                    .fill(.clear)
                    .frame(width: .infinity, height: 200)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24).stroke(
                            .green,
                            style: StrokeStyle(lineWidth: 5.5, dash: [6,4] )
                        )
                    ) //.padding(10)
                MorphoForgeSlotsView(coreString: coreString, leftFrame: $leftFrame, rightFrame: $rightFrame)

            }
            .zIndex(0)
            HStack{
                ForEach(testDataM, id: \.self){ morph in
                    Button {
                        print(morph)
                    } label: {
                        MorphoForgeChevronView(thisString: morph, leftFrame: $leftFrame, rightFrame: $rightFrame)
                            .foregroundStyle(.white)
                    }
                }
                .padding(.horizontal, -55)
                .offset(x:20)
                
            }
            .zIndex(1)
            Spacer()
        }
        .environment(mfmv)
    }
}

#Preview {
    MorphoForgeGameView()
}
// vertical > 195 and less than 385
// released x value is between 0 and 200
