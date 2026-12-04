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

    @ScaledMetric(relativeTo: .largeTitle) private var wordSize = 44.0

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
                
                //Icone indice (ampoule)
                Button {
                    showHint.toggle()
                } label: {
                    Image(systemName: showHint ? "lightbulb.fill" : "lightbulb")
                        .frame(width: 44, height: 44)
                        .background(
                            hintColor.opacity(showHint ? 0.30 : 0.15),
                            in: Circle()
                        )
                        .overlay(
                            Circle()
                                .stroke(hintColor.opacity(0.6), lineWidth: 0.6)
                        ) .foregroundStyle(hintColor)
                }
                
                
                
                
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
            
            Text("/e.mɛʁ.ve.je/")
                .font(.title2)
                .foregroundStyle(.fauxBlanc100)
                .padding(.bottom, 24)
            
            
            HStack {
               
                ZStack(alignment: .center) {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("Définition")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .tracking(3)
                            .foregroundStyle(.jade100)
                            .blur(radius: 7)
                        
                        Text(currentWord.definitions.first ?? "")
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundStyle(.fauxBlanc100)
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)
                            .layoutPriority(1)
                            .blur(radius: 7)
                            .accessibilityHidden(true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    VStack {
                        HStack{
                            Image(systemName: "hand.tap.fill")
                            Text("2 fois")
                        }
                            Text("pour voir la définition")
              
                    }
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 8)
                    .foregroundStyle(.fauxBlanc100)

                    .font(.title3)
                    .fontWeight(.semibold)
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
            .contentShape(Rectangle())
            .onTapGesture(count:2) {
                isFlipped.toggle()
                showHint = false
            }
            
            
            
        
        
        // Espace réservé à l'exemple du verso
        
        VStack(alignment: .leading, spacing: 8) {
            Text("Indice")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.jade100)
            
            Text("Synonyme : \(currentWord.synonymes.first?.formeDico ?? "Aucun synonyme disponible.")")
                .font(.title3)
                .foregroundStyle(.fauxBlanc100)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .opacity(showHint ? 1 : 0)
        
        
    } //Fin vignette
    
        .padding(.top, 12)
        .padding(.bottom, 32)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity)
        .frame(height: 470, alignment: .top)
    
    // Fond dégradé
        .background(
            LinearGradient(
                colors: [
                    .violet100.opacity(0.85),
                    .violet100,
                    .bleuIndigo100
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 20)
        )
    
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
