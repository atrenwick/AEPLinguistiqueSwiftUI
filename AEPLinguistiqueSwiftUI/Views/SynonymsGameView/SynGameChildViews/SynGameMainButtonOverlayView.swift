//
//  SynGameMainButtonOverlayView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//
import SwiftUI

struct SynGameMainButtonOverlayView: View{
    let isCorrect: Bool
    var body: some View{
        
        switch isCorrect {
            case true:
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 36))
                    .foregroundStyle(.white)
                    .padding(4)
                    .background(Circle().fill(.green))
                    .overlay(
                        Circle()
                            .strokeBorder(.white, lineWidth: 1)
                    )
                    .offset(x: -30, y: -8)

            default:
                Text("X")
                    .font(.system(size: 48))
                    .foregroundStyle(.white)
                    .padding(4)
                    .background(Circle().fill(.red))
                    .overlay(
                        Circle()
                            .strokeBorder(.white, lineWidth: 1)
                    )
                    .offset(x: -30, y: -8)

        }
    }
}
