//
//  MotDetailTitleView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import SwiftUI

struct MotDetailTitleView: View {
    
    let mot: MotClass
    
    var body: some View {
        
        HStack{
            if !mot.prefixes.isEmpty {
                ForEach(mot.prefixes){pf in
                    Text(pf.core + " + ")
                }
            }
            
            if mot.racineMot != nil {
                Text(mot.racineMot!.formeDico)
            } else {
                Text(mot.racineMorph!.core)
            }
            
            if !mot.suffixes.isEmpty {
                ForEach(mot.suffixes){af in
                    Text(" + " + af.core)
                }
            }
        }
    }
    
}

#Preview {
    MotDetailTitleView(mot: SampleData.coloriage)
}
