//
//  IntrusGameTimeUpOverlayView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-04.
//
import SwiftUI

struct IntrusGameTimeUpOverlayView: View{
    
    var body: some View {
        
        VStack{
            Image(systemName: "stopwatch")
                .font(.system(size: 36))
                .foregroundStyle(.gray)
            Text("Temps écoulé !")
                .font(.system(size: 24))
                .padding(.top, 20)
        }
        .padding(.horizontal, 50)
        .padding(.vertical, 100)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.thickMaterial)
        )
    }
}
