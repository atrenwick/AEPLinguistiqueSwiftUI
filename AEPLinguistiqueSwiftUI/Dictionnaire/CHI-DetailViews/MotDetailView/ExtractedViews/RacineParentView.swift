//
//  RacineParentView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 04/12/2026.
//

import SwiftUI

struct RacineParentView: View {

    let racine: RacineMorphClass
    
    var body: some View {
        
        
        VStack(spacing: 5){
            Text(racine.core)
                .bold()
                .foregroundStyle(.bleuIndigo100)
            Text(racine.origine)
                .foregroundStyle(.gray)
                .italic()
                .font(.callout)
        }
        .padding()
        .background(.bleuIndigo15)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(
            color: .black.opacity(0.15),
            radius: CGFloat(15),
            x: CGFloat(5),
            y: CGFloat(5)
        )
        
    }
}

#Preview {
    RacineParentView(racine: SampleData.racineColor)
}
