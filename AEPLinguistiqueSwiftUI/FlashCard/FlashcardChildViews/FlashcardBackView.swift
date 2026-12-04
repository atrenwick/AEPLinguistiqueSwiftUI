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

    @ScaledMetric(relativeTo: .largeTitle) private var wordSize = 44.0

    var body: some View {

        VStack  {
            
            // Nature grammaticale et bouton audio
            
            HStack {
                
                Text(currentWord.partieDiscours.rawValue)
                    .font(.title2)
                    .foregroundStyle(.fauxBlanc100)
                
                Spacer()
                
                FlashcardSpeakerView(
                    isSpeaking: isSpeaking,
                    playAudio: playAudio
                )
                
            }
            
            // Mot recherché
            
            Text(currentWord.formeDico.isEmpty ? "Mot indisponible" : currentWord.formeDico)
                .font(.system(
                    size: wordSize,
                    weight: .semibold,
                    design: .serif
                ))
                .fontWeight(.bold)
                .foregroundStyle(.fauxBlanc100)
            
            // Phonétique
            
            Text("/e.mɛʁ.ve.je/")
                .font(.title2)
                .foregroundStyle(.fauxBlanc100.opacity(0.85))
                .padding(.bottom, 24)
            
            
            
            // Début de l'encart pour la définition
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text("Définition")
                  
                    .fontWeight(.semibold)
                    .tracking(1)
                    .foregroundStyle(.jade100)
                
                Text(currentWord.definitions.first ?? "")
                   
                    .fontWeight(.medium)
                    .foregroundStyle(.fauxBlanc100)
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)
                    .layoutPriority(1)
            }
             .padding(.vertical, 8)
            .padding(.horizontal, 12)
            .font(.title2)
            .fontWeight(.bold)
            .frame(maxWidth: .infinity, minHeight: 160, alignment: .topLeading)
            
            
            // Background de l'encart de définition
            .background(
                .fauxBlanc100.opacity(0.2),
                in: RoundedRectangle(cornerRadius: 12)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.fauxBlanc100.opacity(0.35), lineWidth: 0.6)
            )
            .compositingGroup()
            .shadow(
                color: .black.opacity(0.3),
                radius: 5,
                x: -10,
                y: 7
            )
            
            // Exemple
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text("Exemple")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .tracking(3)
                    .foregroundStyle(.jade100)
                
                Text(currentWord.exemples.first ?? "Aucun exemple disponible.")
                    .font(.title2)
                    .italic()
                    .foregroundStyle(.fauxBlanc100)
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)
                    .layoutPriority(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)
            .padding(.top, 8)
            
            
        } //Fin de la vignette
        
        .padding(.top, 12)
        .padding(.bottom, 32)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity)
        .frame(height: 470, alignment: .top)
        
        
        
        // Fond lavande de la grande card
        
        // Fond dégradé du verso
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
        
        // Bordure violette
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.violet100.opacity(0.35), lineWidth: 1)
        )
        
        // Ombre de la grande carte au verso
        .compositingGroup()
        .shadow(
            color: .violet100.opacity(0.35),
            radius: 8,
            x: 0,
            y: 6
        )

    }
}
