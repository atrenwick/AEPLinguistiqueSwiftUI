//
//  DefinitionDGView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 03/12/2026.
//
// ROMAIN CONFRERE

import SwiftUI

struct DefinitionDGView: View {
    
    let mot: MotClass
    let partieDiscours: String
    
    @State private var isDGExpanded: Bool = false
    
    var body: some View {
        
        DisclosureGroup(isExpanded: $isDGExpanded) {
            
            Text(partieDiscours)
                .padding(.bottom)
                .foregroundStyle(.gray)
                .italic()
                .font(.callout)
            
            
            ForEach(mot.definitions, id:\.self){def in
                HStack{
                    Text("• " + def)
                    Spacer()
                }
            }
        } label: {
            Text(mot.definitions.count == 1 ? "Définition" : "Définitions")
                .bold()
        }
        .padding()
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(
            color: .black.opacity(0.15),
            radius: 15,
            x: 5,
            y: 5
        )
    }
}

#Preview {
    DefinitionDGView(mot: SampleData.coloriage, partieDiscours: "nom masculin")
}
