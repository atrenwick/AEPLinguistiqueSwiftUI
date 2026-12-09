//
//  IntrusGameMainButtonOverlayView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//
import SwiftUI

struct IntrusGameMainButtonOverlayView: View{
    let isCorrect: Bool
    var body: some View{
        
        switch isCorrect {
        case true:
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 36))
                .foregroundStyle(.white)
                .padding(4)
                .background(Circle().fill(.accent))
                .overlay(
                    Circle()
                        .strokeBorder(.white, lineWidth: 1)
                )
                .offset(x: -30, y: -8)
        case false:
            Image(systemName: "xmark.square")
                .font(.system(size: 36))
                .foregroundStyle(.white)
                .padding(4)
                .background(RoundedRectangle(cornerRadius: 8).fill(.red))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(.white, lineWidth: 1)
                )
                .offset(x: -40, y: 0)
                .frame(width: 30, height: 30)
            
            //            default:
            //                Text("X")
            //                    .font(.system(size: 48))
            //                    .foregroundStyle(.white)
            //                    .padding(4)
            //                    .background(Circle().fill(.red))
            //                    .overlay(
            //                        Circle()
            //                            .strokeBorder(.white, lineWidth: 1)
            //                    )
            //                    .offset(x: -30, y: -8)
            
        }
        
    }
}

#Preview {
    IntrusGameMainButtonOverlayView(isCorrect: false) 
}
