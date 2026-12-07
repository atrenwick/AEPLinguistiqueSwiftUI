//
//  MotParentDGView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 04/12/2026.
//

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
                    Image(systemName: "sparkle.magnifyingglass")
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
                radius: CGFloat(15),
                x: CGFloat(5),
                y: CGFloat(5)
            )
            .frame(width: 300)
            
    }
}

#Preview {
    MotParentDGView(mot: SampleData.colorer, partieDiscours: "blabla")
}
