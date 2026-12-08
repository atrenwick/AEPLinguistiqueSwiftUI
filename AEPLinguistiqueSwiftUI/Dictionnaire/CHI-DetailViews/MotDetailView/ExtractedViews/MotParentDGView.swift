//
//  MotParentDGView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 04/12/2026.
//
// ROMAIN CONFRERE

import SwiftUI

struct MotParentDGView: View {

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
                
                if let firstDef = mot.definitions.first {
                    Text(firstDef)
                }
                
                NavigationLink {
                    MotDetailView(mot: mot)
                } label: {
                    HStack{
                        Image(systemName: "sparkle.magnifyingglass")
                        Text("Aller à la définition")
                    }
                    .bold()
                    .foregroundStyle(.jade100)
                    .padding(.top)
                }
                
            } label: {
                Text(mot.formeDico)
                    .bold()
                    .tint(.bleuIndigo100)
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
            .frame(width: 300)
            
    }
}

#Preview {
    MotParentDGView(mot: SampleData.colorer, partieDiscours: "verbe 1er groupe")
}
