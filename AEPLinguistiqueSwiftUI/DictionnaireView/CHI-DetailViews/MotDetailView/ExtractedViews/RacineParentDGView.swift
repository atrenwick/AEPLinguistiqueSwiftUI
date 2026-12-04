//
//  MotParentDGView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 04/12/2026.
//

import SwiftUI

struct RacineParentDGView: View {

    let racine: RacineMorphClass
    
    @State var isDGExpanded: Bool = false
    
    var body: some View {
        
        DisclosureGroup(isExpanded: $isDGExpanded) {
            
            Text(racine.origine)
                .foregroundStyle(.gray)
                .italic()
                .font(.callout)
            
        } label: {
            Spacer()
            Text(racine.core)
                .bold()
                .tint(.bleuIndigo100)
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
        .frame(width: 200)
        
        
    }
}

#Preview {
    RacineParentDGView(racine: SampleData.racineColor)
}
