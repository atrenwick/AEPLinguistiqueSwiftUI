//
//  MotDuJourCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 08/12/2026.
//

import SwiftUI

struct MotDuJourCardView: View {
    let mot: MotClass

    var body: some View {
        VStack(spacing: 14) {
            Text("Mot du jour")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.navy100.opacity(0.75))

            Text(mot.formeDico.capitalized)
                .font(.title)
                .fontWeight(.heavy)
                .foregroundStyle(.navy100)

            if let definition = mot.definitions.first {
                Text(definition)
                    .font(.subheadline)
                    .foregroundStyle(.navy100.opacity(0.85))
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
                    .padding(.horizontal, 8)
            }

            NavigationLink {
                MotDetailView(mot: mot)
            } label: {
                Text("Explorer l'origine")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 10)
                    .background(.bleuIndigo100, in: RoundedRectangle(cornerRadius: 10))
            }
            .padding(.top, 4)
        }
        .padding(.vertical, 22)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
    }
}

#Preview {
    NavigationStack {
        MotDuJourCardView(mot: SampleData.anachronisme)
            .padding()
            .background(Color.fauxBlanc100)
    }
    .environment(UserProfile())
}
