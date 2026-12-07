//
//  DictionnaireCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//

import SwiftUI

struct DictionnaireMotCardView: View {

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
            radius: CGFloat(15),
            x: CGFloat(5),
            y: CGFloat(5)
        )
    }
}

#Preview {
    DictionnaireMotCardView(motTitle: "bob")
}
