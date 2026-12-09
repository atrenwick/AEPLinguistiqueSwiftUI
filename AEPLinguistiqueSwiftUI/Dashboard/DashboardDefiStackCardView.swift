//
//  DashboardDefiStackCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-09.
//

import SwiftUI

struct DashboardDefiStackCardView: View{
    @Environment(DashboardViewModel.self) var dvm
    var body: some View{
        Button {
            dvm.showChallengeAlert = true
        } label: {
            HStack {
                Text("Défi du jour (\(dvm.stats.dailyChallengeMinutes) min)")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.navy100)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.navy100)
            }
            .padding(20)
            .background(.white, in: RoundedRectangle(cornerRadius: 18))
            .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
        }
        
    }
}
