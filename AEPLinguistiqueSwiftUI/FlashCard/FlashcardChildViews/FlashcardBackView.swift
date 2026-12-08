//
//  FlashcardBackView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 03/12/2026.
//

import SwiftUI

struct FlashcardBackView: View {

    let currentWord: MotClass
    let isSpeaking: Bool
    let playAudio: () -> Void
    @AppStorage("showPhonetics") private var showPhonetics = true

    @ScaledMetric(relativeTo: .largeTitle) private var wordSize = 40.0

    var body: some View {

        VStack  {
            
            // Nature grammaticale et bouton audio
            
            HStack {
                
                Text(currentWord.partieDiscours.rawValue)
                    .font(.title3)
                    .foregroundStyle(.fauxBlanc100)
                
                Spacer()
                
                FlashcardSpeakerView(
                    isSpeaking: isSpeaking,
                    playAudio: playAudio,
                    isLightBackground: false
                )
                
            }
            
            // Mot recherché
            
            Text(currentWord.formeDico.isEmpty ? "Mot indisponible" : currentWord.formeDico)
                .font(.system(
                    size: wordSize,
                    weight: .semibold,
                    design: .default
                ))
                .fontWeight(.bold)
                .foregroundStyle(.fauxBlanc100)
            
            // Phonétique
            
            Text(flashcardPhonetics[currentWord.formeDico] ?? " ")
                .font(.title3)
                .foregroundStyle(.fauxBlanc100)
                .opacity(showPhonetics ? 1 : 0)
                .accessibilityHidden(!showPhonetics)
                .padding(.bottom, 24)
            
            
            
            // Début de l'encart pour la définition
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text("Définition")
                  
                    .fontWeight(.semibold)
                    .tracking(1)
                    .foregroundStyle(.violet100)
                
                Text(currentWord.definitions.first ?? "")
                   
                    .fontWeight(.medium)
                    .foregroundStyle(.navy100)
                    .lineLimit(nil)
                    .lineSpacing(-2)
                    .fixedSize(horizontal: false, vertical: true)
                    .layoutPriority(1)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
             .padding(.vertical, 12)
            .padding(.horizontal, 12)
            .font(.title2)
            .fontWeight(.bold)
            .frame(maxWidth: .infinity, minHeight: 130, alignment: .leading)
            
          
          
           
            
            // Background de l'encart de définition
            .background(
                .fauxBlanc100.opacity(0.85),
                in: RoundedRectangle(cornerRadius: 12)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.fauxBlanc100.opacity(0.35), lineWidth: 0.6)
            )
            .compositingGroup()
            .shadow(   color: .fauxBlanc100.opacity(0.5),
                       radius: 3,
                       x: 0,
                       y: 2)
            
            // Exemple
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text("Exemple")
                    .font(.title2)
                    .fontWeight(.bold)
                    .tracking(1)
                    .foregroundStyle(.fauxBlanc100)
                
                Text(currentWord.exemples.first ?? "Aucun exemple disponible.")
                    .font(.title2)
                    .foregroundStyle(.fauxBlanc100)
                    .lineLimit(nil)
                    .lineSpacing(-2)
                    .fixedSize(horizontal: false, vertical: true)
                    .layoutPriority(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 12)
            .padding(.top, 8)
            
            
        } //Fin de la vignette
        
        .padding(.top, 16)
        .padding(.bottom, 32)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity)
        .frame(height: 440, alignment: .top)
        
        
      
       
        // Fond dégradé du verso
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            .violet100.opacity(0.85),
                            .violet100,
                            .bleuIndigo100
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }

        // Bordure lumineuse
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.fauxBlanc100.opacity(0.35), lineWidth: 1)
        )
           
    
        
        // Ombre de la grande carte au verso
        .compositingGroup()
        .shadow(
            color: .violet100.opacity(0.35),
            radius: 4,
            x: 0,
            y: 2
        )

    }
}


#Preview {
    FlashcardBackView(
        currentWord: flashcardData[0],
        isSpeaking: false,
        playAudio: {}
    )
    .padding()
}
