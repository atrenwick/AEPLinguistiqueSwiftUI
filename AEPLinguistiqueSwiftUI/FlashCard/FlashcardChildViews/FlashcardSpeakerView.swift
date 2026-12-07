//
//  FlashcardSpeakerView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 03/12/2026.
//

import SwiftUI

struct FlashcardSpeakerView: View {

    let isSpeaking: Bool
    let playAudio: () -> Void
    var isLightBackground = false

    private var speakerOnColor: Color {
        if isSpeaking {
            return .jade100
        } else if isLightBackground {
            return .navy100
        } else {
            return .fauxBlanc100
        }
    }

    var body: some View {

        Button {
            playAudio()
        } label: {
            Image(systemName: "speaker.wave.3")
                .frame(width: 44, height: 44)
                .background(
                    speakerOnColor.opacity(0.15),
                    in: Circle()
                )
                .overlay(
                    Circle()
                        .stroke(speakerOnColor.opacity(0.6), lineWidth: 0.6)
                )
                .foregroundStyle(speakerOnColor)
        }
    }
}

#Preview {
    FlashcardSpeakerView(
        isSpeaking: false,
        playAudio: {}
    )
    .padding()
    .background(Color.violet100)
}
