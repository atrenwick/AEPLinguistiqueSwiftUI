//
//  FlashcardProgressView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 03/12/2026.
//

import SwiftUI

struct FlashcardProgressView: View {

    let currentCard: Int
    let totalCards: Int
    let answers: [Bool?]

    var body: some View {

        HStack {
            HStack(spacing: 4) {
                ForEach(0..<totalCards, id: \.self) { index in
                    if answers[index] == true {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.jade100)
                            .frame(height: 8)
                    } else if answers[index] == false {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.red)
                            .frame(height: 8)
                    } else {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 8)
                    }
                }
            }

            Text("\(currentCard + 1)/\(totalCards)")
                .padding(.horizontal, 16)
        }
        .padding(.bottom, 32)
        .layoutPriority(1)
    }
}

#Preview {
    FlashcardProgressView(
        currentCard: 2,
        totalCards: 5,
        answers: [true, false, nil, nil, nil]
    )
}
