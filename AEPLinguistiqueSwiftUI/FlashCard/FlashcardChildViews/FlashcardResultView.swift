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

        VStack(spacing: 16) {

            // Titre du bilan
            HStack(spacing: 12) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 32))
                    .foregroundStyle(.jade100)

                Text("Session terminée !")
                    .font(.title2)
                    .fontWeight(.bold)
            }

            // Résultats
            HStack(spacing: 32) {

                VStack(spacing: 8) {
                    Text("\(knownWordsCount)")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Mots connus")
                        .font(.subheadline)
                }
                .foregroundStyle(.jade100)

                VStack(spacing: 8) {
                    Text("\(reviewWordsCount)")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("À réviser")
                        .font(.subheadline)
                }
                .foregroundStyle(.red)
            }

            Divider()

            // Liste des mots à réviser
            if !wordsToReview.isEmpty {

                VStack(alignment: .leading, spacing: 8) {

                    Text("Mots à réviser")
                        .font(.headline)
                        .padding(.bottom, 4)

                    ForEach(wordsToReview) { word in
                        Text("• \(word.formeDico)")
                            .font(.title3)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

            } else {

                Text("Bravo ! Aucun mot à réviser.")
                    .font(.headline)
                    .foregroundStyle(.jade100)
            }

            Spacer(minLength: 0)

            // Bouton nouvelle session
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
        .padding(.vertical, 16)
        .padding(.horizontal, 16)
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
