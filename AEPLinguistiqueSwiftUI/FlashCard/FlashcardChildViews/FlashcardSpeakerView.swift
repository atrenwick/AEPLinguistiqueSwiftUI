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

    private var speakerOnColor: Color {
        isSpeaking ? .jade100 : .fauxBlanc100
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
