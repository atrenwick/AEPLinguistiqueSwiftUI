//
//  StatCircularProgressView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import SwiftUI

struct StatCircularProgressView: View {
    let valueText: String
    let label: String
    let progress: Double
    let ringColor: Color
    
    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                Circle()
                    .stroke(ringColor.opacity(0.22), lineWidth: 7)
                
                Circle()
                    .trim(from: 0, to: min(max(progress, 0), 1))
                    .stroke(
                        ringColor,
                        style: StrokeStyle(lineWidth: 7, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                
                Text(valueText)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(.navy100)
            }
            .frame(width: 74, height: 74)
            
            Text(label)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundStyle(.navy100)
        }
        .frame(maxWidth: .infinity)
    }
}
