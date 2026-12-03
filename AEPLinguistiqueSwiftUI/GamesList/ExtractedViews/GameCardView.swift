//
//  GameCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import SwiftUI

struct GameCardView: View {
    let game: GameItemModel
    
    var body: some View {
        VStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.bleuIndigo15.opacity(0.5))
                    .frame(width: 64, height: 64)
                
                Image(systemName: game.iconName)
                    .font(.title2)
                    .foregroundStyle(.bleuIndigo100)
            }
            
            Text(game.title)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundStyle(.navy100)
            
            ZStack {
                Circle()
                    .stroke(.bleuIndigo100.opacity(0.2), lineWidth: 4.5)
                
                Circle()
                    .trim(from: 0, to: Double(game.completionPercent) / 100.0)
                    .stroke(
                        .bleuIndigo100,
                        style: StrokeStyle(lineWidth: 4.5, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                
                Text("\(game.completionPercent)%")
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundStyle(.navy100)
            }
            .frame(width: 46, height: 46)
        }
        .padding(.vertical, 22)
        .padding(.horizontal, 12)
        .frame(maxWidth: .infinity)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
    }
}
