//
//  DashboardUserStatisticsView.swift
//  AEPLinguistiqueSwiftUI
//  Created by Eugenia le XX/1X/2026
//  Extracted to a view by Adam on 08/12/2026.
//
import SwiftUI

struct DashboardUserStatisticsCardView: View {
    // MARK: - Subviews
    @Environment(UserProfile.self) private var userProfile
    @Environment(DashboardViewModel.self) var dvm
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Tes statistiques")
                .font(.headline)
                .fontWeight(.bold)
                .foregroundStyle(.navy100)
            
            HStack(spacing: 12) {
                StatCircularProgressView(
                    valueText: "\(userProfile.masteredWords.count)/\(userProfile.studyingWords.count)",
                    label: "Mots appris",
                    progress: userProfile.wordsProgress,
                    ringColor: .bleuIndigo100
                )
                
                StatCircularProgressView(
                    valueText: "\(dvm.stats.retentionPercent)%",
                    label: "Rétention",
                    progress: dvm.retentionProgress,
                    ringColor: .jade100
                )
                
                StatCircularProgressView(
                    valueText: "\(userProfile.masteredRootsCount)/\(userProfile.studyingRootsCount)",
                    label: "Racines",
                    progress: userProfile.rootsProgress,
                    ringColor: .violet100
                )
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
    }
}
