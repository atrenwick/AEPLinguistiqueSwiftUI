//
//  DicoMotCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//
// ROMAIN CONFRERE

import SwiftUI

struct DicoMotCardView: View {

    let motTitle: String

    var body: some View {

        HStack {
            Text(motTitle)
                .bold()

            Spacer()

            Image(systemName: "chevron.right")
        }
        .foregroundStyle(Color.bleuIndigo100)
        .padding()
        .background(Color.bleuIndigo15)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .shadow(
            color: .black.opacity(0.15),
            radius: 15,
            x: 5,
            y: 5
        )
    }
}

#Preview {
    DicoMotCardView(motTitle: "coloriage, coloriages")
}
