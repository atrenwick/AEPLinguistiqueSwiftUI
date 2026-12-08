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
        ZStack (alignment: .top) {
            Color(.systemGray6)
            .ignoresSafeArea()
            VStack(spacing: 24) {
               
                // Titre du bilan
                HStack(spacing: 12) {
                    
                    Image(systemName: "checkmark.circle.fill")
                          .font(.system(size: 44))
                          .foregroundStyle(.jade100)
                    
                    Text("Session terminée !")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundStyle(.navy100)
                }
                .padding(.top, 16)
                
                // Résultats
                HStack(spacing: 16) {

                    // Mots connus
                    VStack(spacing: 8) {
                        Text("\(knownWordsCount)")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(.violet100)

                        Text("Mots connus")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(.navy100)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(
                        .fauxBlanc100,
                        in: RoundedRectangle(cornerRadius: 16)
                    )

                    // Mots à réviser
                    VStack(spacing: 8) {
                        Text("\(reviewWordsCount)")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(.red)

                        Text("À réviser")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(.navy100)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(
                        .fauxBlanc100,
                        in: RoundedRectangle(cornerRadius: 16)
                    )
                }.padding(.horizontal, 16)
                
                Divider()
                
                // Liste des mots à réviser
                if !wordsToReview.isEmpty {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("À réviser")
                            .font(.title)
                            .fontWeight(.semibold)
                            .foregroundStyle(.violet100)
                            .padding(.bottom, 4)
                        
                        ForEach(wordsToReview) { word in
                            Text("\(word.formeDico)")
                                .font(.title2)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 90)
                    
                } else {
                    
                    Text("Bravo ! Aucun mot à réviser.")
                        .font(.headline)
                        .foregroundStyle(.jade100)
                }
                
                Spacer(minLength: 0)
                Divider()
                
                // Bouton nouvelle session
                Button {
                    restartSession()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.clockwise")
                        Text("Nouvelle session")
                    }
                    .fontWeight(.semibold)
                    
                    .foregroundStyle(.violet100)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 14)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.violet100, lineWidth: 1.5)
                    )
                }
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 24)
            .frame(maxWidth: .infinity)
            
        }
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
