//
//  AffixeDGView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 07/12/2026.
//

import SwiftUI

struct AffixeDGView: View {
    
    let affixe: AffixeClass
    let formattedCore: String
    
    @State private var isDGExpanded: Bool = false
    
    var body: some View {
    
        DisclosureGroup(isExpanded: $isDGExpanded) {
            
            Divider().hidden()
            
            ForEach(affixe.sens, id:\.self){sens in
                HStack{
                    Text("• " + sens)
                    Spacer()
                }
            }
            
        } label: {
            
            HStack(alignment: .bottom){
                Text(formattedCore)
                    .bold()
                    .tint(.violet100)
                    .padding(.trailing)
                
                Text(affixe.origine)
                    .foregroundStyle(.gray)
                    .italic()
                    .font(.callout)
            }
        }
        .padding()
        .background(.violet15)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(
            color: .black.opacity(0.15),
            radius: CGFloat(15),
            x: CGFloat(5),
            y: CGFloat(5)
        )
        .frame(width: 300)
        .padding(.top)
        
        
    }
}

#Preview {
    AffixeDGView(affixe: SampleData.colorisation.suffixes[0], formattedCore: SampleData.colorisation.suffixes[0].core)
}
