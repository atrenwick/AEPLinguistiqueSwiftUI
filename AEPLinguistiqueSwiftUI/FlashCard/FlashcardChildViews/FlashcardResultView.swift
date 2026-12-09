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
                            .foregroundStyle(.jade100)
                        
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
                    .shadow(
                        color: .navy100.opacity(0.12),
                        radius: 6,
                        x: 0,
                        y: 4
                    )
                    
                    // Mots à réviser
                    VStack(spacing: 8) {
                        Text("\(reviewWordsCount)")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(.red)
                        
                        Text("Mots à réviser")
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
                    .shadow(
                        color: .navy100.opacity(0.12),
                        radius: 6,
                        x: 0,
                        y: 4
                    )
                }
                
                
                // Liste des mots à réviser
                if !wordsToReview.isEmpty {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("À réviser")
                            .font(.title)
                            .fontWeight(.semibold)
                            .foregroundStyle(.red)
                            .padding(.bottom, 4)
                        
                        ForEach(wordsToReview) { word in
                            Text("\(word.formeDico)")
                                .font(.title2)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(16)
                    .background(.fauxBlanc100, in: RoundedRectangle(cornerRadius: 16))
                    .shadow(
                        color: .navy100.opacity(0.12),
                        radius: 6,
                        x: 0,
                        y: 4
                    )
                    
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
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.fauxBlanc100)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        .violet100, in:
                            RoundedRectangle(cornerRadius: 12)
                    )
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 80)
            
            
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
