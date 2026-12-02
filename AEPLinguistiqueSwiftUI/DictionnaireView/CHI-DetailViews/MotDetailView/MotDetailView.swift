//
//  MotDetailView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import SwiftUI

struct MotDetailView: View {
    
    let mot: MotClass
    
    @State private var pickerValue: Int = 1
    
    var body: some View {
        
        VStack{
            
            // TODO: Add color + bold() link to picker ?
            MotDetailTitleView(mot: mot)
            
            
            // TODO: Finish adaptive picker (make 4 extracted views ?)
            
            Picker("", selection: $pickerValue) {
                Image(systemName: "arrow.backward.to.line").tag(0)
                Image(systemName: "arrow.right.and.line.vertical.and.arrow.left").tag(1)
                Image(systemName: "arrow.forward.to.line").tag(2)
            }.pickerStyle(.segmented)
                
            // TODO: Add root chain + everything else
            
            
        }
        .navigationTitle(mot.formeDico)
        .toolbarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    MotDetailView(mot: SampleData.coloriage)
}
