//
//  DefinitionDGView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 03/12/2026.
//!

import SwiftUI

func getPartieDiscours(mot: MotClass) -> String {
    var definitionText: String = mot.partieDiscours.rawValue
    if let nom = mot as? NomClass {
        definitionText += " " + nom.genre.rawValue
    }
    
    if let verbe = mot as? VerbeClass {
        definitionText += " " + verbe.groupe.rawValue
    }
    
    return definitionText
}

struct DefinitionDGView: View {
    
    let mot: MotClass
    
    @State var isDGExpanded: Bool = false
    
    var body: some View {
        
        DisclosureGroup(isExpanded: $isDGExpanded) {
            
            Text(getPartieDiscours(mot: mot))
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
            radius: CGFloat(15),
            x: CGFloat(5),
            y: CGFloat(5)
        )
        
        

        
        
    }
}

#Preview {
    DefinitionDGView(mot: SampleData.coloriage)
}
