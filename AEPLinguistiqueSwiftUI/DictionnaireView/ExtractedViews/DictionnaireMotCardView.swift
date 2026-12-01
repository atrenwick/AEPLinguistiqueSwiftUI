//
//  DictionnaireCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//

import SwiftUI

struct DictionnaireMotCardView: View {
    
    let mot: MotClass
    
    var body: some View {
        
        HStack{
            if let nom = mot as? NomClass{
                Text(nom.formeDico + ", " + nom.formePlu)
            } else if let adj = mot as? AdjectifClass {
                Text(adj.formeDico != adj.formeFem ? adj.formeDico + ", " + adj.formeFem : adj.formeDico)
            } else {
                Text(mot.formeDico)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
        }
        .foregroundStyle(Color.bleuIndigo100)
        .bold()
        .padding()
        .background(Color.bleuIndigo15)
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
    DictionnaireMotCardView(mot: SampleData.coloriage)
}
