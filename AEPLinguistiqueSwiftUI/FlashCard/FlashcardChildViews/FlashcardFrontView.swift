//
//  FlashcardFrontView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 03/12/2026.
//

import SwiftUI

struct FlashcardFrontView: View {
    
    let currentWord: MotClass
    let isSpeaking: Bool
    let playAudio: () -> Void
    @Binding var isFlipped: Bool
    @Binding var showHint: Bool
    
    @AppStorage("showPhonetics") private var showPhonetics = true

    let flipCard: () -> Void
    
    @ScaledMetric(relativeTo: .largeTitle) private var wordSize = 34.0
    
    private var hintColor: Color {
        showHint ? .jade100 : .fauxBlanc100
    }
    
    var body: some View {
        
        VStack {
            
            HStack {
                
                Text(currentWord.partieDiscours.rawValue)
                    .font(.title2)
                    .foregroundStyle(.fauxBlanc100)
                
                Spacer()
                

                
                //Icone speaker
                
                FlashcardSpeakerView(
                    isSpeaking: isSpeaking,
                    playAudio: playAudio
                )
                
            }
            
            
            Text(currentWord.formeDico.isEmpty ? "Mot indisponible" : currentWord.formeDico)
                .font(.system(size: wordSize, weight: .semibold, design: .serif))
                .fontWeight(.bold)
                .foregroundStyle(.fauxBlanc100)
            
            Text(flashcardPhonetics[currentWord.formeDico] ?? " ")
                .font(.title2)
                .foregroundStyle(.fauxBlanc100)
                .opacity(showPhonetics ? 1 : 0)
                .accessibilityHidden(!showPhonetics)
                .padding(.bottom, 24)
            
            
            HStack {
                
                ZStack(alignment: .center) {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("Synonyme")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .tracking(2)
                            .foregroundStyle(.jade100)
                        
                        Text(currentWord.synonymes.first?.formeDico ?? "Aucun synonyme disponible.")
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundStyle(.fauxBlanc100)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .blur(radius: showHint ? 0 : 7)
                    .accessibilityHidden(!showHint)
                    
                    if !showHint {
                        
                        Button {
                            withAnimation(.easeInOut(duration: 0.4)) {
                                showHint.toggle()
                            }
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "lightbulb")
                                Text("Voir l’indice")
                            }
                            .foregroundStyle(.fauxBlanc100)
                            .font(.title2)
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity, minHeight: 112)
                            .contentShape(Rectangle())
                        }
                        .transition(.opacity)
                    }
                }
            }
            .padding(.vertical, 24)
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity, minHeight: 160, alignment: .center)
            .background(
                .fauxBlanc100.opacity(0.2),
                in: RoundedRectangle(cornerRadius: 12)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.fauxBlanc100.opacity(0.35), lineWidth: 0.6)
            )
            .compositingGroup()
            .shadow(color: .black.opacity(0.3),
                    radius: 5, x: -10, y: 7)
            Spacer()

            HStack(spacing: 8) {
                Image(systemName: "hand.tap.fill")
                Text("2 fois pour voir le verso")
            }
            
            .font(.title3)
            .fontWeight(.medium)
            .foregroundStyle(.fauxBlanc100)
            
       
            
        } //Fin vignette
        
        .padding(.top, 12)
        .padding(.bottom, 32)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity)
        .frame(height: 470, alignment: .top)
        
        // Fond dégradé
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [.violet100.opacity(0.85),
                                 .violet100,
                                 .bleuIndigo100],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .contentShape(Rectangle())
                .onTapGesture(count: 2) {
                    flipCard()
                }
        }
        
        // Bordure lumineuse
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.fauxBlanc100.opacity(0.35), lineWidth: 1)
        )
        
        
        // Ombre de la carte
        .compositingGroup()
        .shadow(
            color: .violet100.opacity(0.35),
            radius: 8,
            x: 0,
            y: 6
        )
        
    }
}


#Preview {
    FlashcardFrontView(
        currentWord: flashcardData[0],
    isSpeaking: false,
        playAudio: {},
        isFlipped: .constant(false),
        showHint: .constant(false),
        flipCard: {}
    )
    .padding()
}
