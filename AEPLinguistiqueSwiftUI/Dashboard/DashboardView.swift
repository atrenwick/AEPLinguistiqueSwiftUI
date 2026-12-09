//
//  DashboardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//  Remanié un peu par Adam le 2026-12-08

import SwiftUI

struct DashboardView: View {
    @Environment(UserProfile.self) private var userProfile
    @State private var dvm = DashboardViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.fauxBlanc100.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // header and 3 cards
                        DashboardHeaderView()

                        WordOfTheDayCardView()
                        DashboardUserStatisticsCardView()
                        DashboardDefiStackCardView()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 24)
                }
            }
            // Word of the day alert
            .alert(dvm.wordOfTheDayOrigin, isPresented: $dvm.showOriginAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(dvm.wordOfTheDayText)
            }
        }
    }
    
    // MARK: - Subviews
    
    private var userStatistics: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Vos statistiques")
                .font(.headline)
                .fontWeight(.bold)
                .foregroundStyle(.navy100)
            
            // Daily challenge alert
            .alert(dvm.dailyChallengeNamestring, isPresented: $dvm.showChallengeAlert) {
                Button("Commencer", role: .cancel) { }
            } message: {
                Text(dvm.dailyChallengeText)
            }
        }
        .environment(dvm)
    }
}

#Preview {
    DashboardView()
        .environment(UserProfile())
}
