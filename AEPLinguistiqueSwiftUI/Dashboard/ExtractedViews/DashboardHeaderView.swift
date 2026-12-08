//
//  DashboardHeaderView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 08/12/2026.
//

import SwiftUI

struct DashboardHeaderView: View {
    
    let avatarName: String
    let userName: String
    let streakDays: Int
    
    var body: some View {
        HStack(spacing: 12) {
            Image(avatarName)
                .resizable()
                .scaledToFit()
                .frame(width: 38, height: 38)
                .foregroundStyle(.navy100)
            
            Text("Bonjour \(userName) !")
                .font(.headline)
                .fontWeight(.bold)
                .foregroundStyle(.navy100)
            
            Spacer()
            
            HStack(spacing: 5) {
                Image(systemName: "flame.fill")
                    .font(.caption)
                    .foregroundStyle(.orange)
                
                Text("\(streakDays) j")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(.navy100)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(.white, in: Capsule())
            .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
        }
    }
}

#Preview {
    DashboardHeaderView(avatarName: "clara_pp", userName: "Clara", streakDays: 7)
}
