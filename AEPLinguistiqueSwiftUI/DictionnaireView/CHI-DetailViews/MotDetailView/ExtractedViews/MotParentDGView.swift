//
//  MotParentDGView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 04/12/2026.
//

import SwiftUI

struct MotParentDGView: View {

    let mot: MotClass
    
    @State var isDGExpanded: Bool = false
    
    var body: some View {
        
            DisclosureGroup(isExpanded: $isDGExpanded) {
                
                Text(getPartieDiscours(mot: mot))
                    .padding(.bottom)
                    .foregroundStyle(.gray)
                    .italic()
                    .font(.callout)
                
                Text(mot.definitions[0])
                
                NavigationLink {
                    MotDetailView(mot: mot)
                } label: {
                    Image(systemName: "sparkle.magnifyingglass")
                        .bold()
                        .foregroundStyle(.jade100)
                        .padding(.top)
                }
                
                
                
                
                
            } label: {
                Spacer()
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
    MotParentDGView(mot: SampleData.colorer)
}
