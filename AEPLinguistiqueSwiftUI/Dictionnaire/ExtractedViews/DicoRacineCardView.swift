//
//  DicoRacineCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//
// ROMAIN CONFRERE

import SwiftUI

struct DicoRacineCardView: View {
    
    let racine: RacineMorphClass
    
    var body: some View {
        
        HStack{
            Text(racine.core)
                .padding(.trailing)
                .bold()
            Text(racine.origine)
                .foregroundStyle(.gray)
                .italic()
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .hidden() // Could not link it to child view
        }
        .foregroundStyle(Color.violet100)
        .padding()
        .background(Color.violet15)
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
    DicoRacineCardView(racine: SampleData.racineColor)
}
