//
//  DictionnaireCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//

import SwiftUI

struct DictionnaireRacineCardView: View {
    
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
        }
        .foregroundStyle(Color.violet100)
        .padding()
        .background(Color.violet15)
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
    DictionnaireRacineCardView(racine: SampleData.racineColor)
}
