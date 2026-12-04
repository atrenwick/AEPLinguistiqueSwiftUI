//
//  FlashcardResultView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 03/12/2026.
//

import SwiftUI

struct FlashcardResultView: View {

    let knownWordsCount: Int
    let reviewWordsCount: Int
    let wordsToReview: [MotClass]
    let restartSession: () -> Void

    var body: some View {

        VStack(spacing: 24) {

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.jade100)

            Text("Session terminée !")
                .font(.title)
                .fontWeight(.bold)

            Text("Mots connus : \(knownWordsCount)")
                .foregroundStyle(.jade100)

            Text("Mots à réviser : \(reviewWordsCount)")
                .foregroundStyle(.red)

            ForEach(wordsToReview) { word in
                Text(word.formeDico)
                    .font(.title3)
            }

            Button {
                restartSession()
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "arrow.clockwise")
                    Text("Nouvelle session")
                }
                .fontWeight(.semibold)
                .foregroundStyle(.jade100)
                .padding(.horizontal, 24)
                .padding(.vertical, 14)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(.jade100, lineWidth: 1.5)
                )
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 470)
    }
}

#Preview {
    FlashcardResultView(
        knownWordsCount: 3,
        reviewWordsCount: 2,
        wordsToReview: [flashcardData[0], flashcardData[1]],
        restartSession: {}
    )
}
