//
//  DashboardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import SwiftUI

struct DashboardView: View {
    
    @Environment(UserProfile.self) private var userProfile
    @State private var viewModel = DashboardViewModel()
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.fauxBlanc100
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .center, spacing: 20) {

                        DashboardHeaderView(avatarName: userProfile.avatarName, userName: userProfile.userName, streakDays: userProfile.streakDays)
                        .padding(.top, 8)
                        
//                        WordOfTheDayCardView(
//                            word: viewModel.stats.wordOfTheDay,
//                            morphemes: viewModel.stats.morphemes,
//                            onExploreTap: {
//                                viewModel.showOriginAlert = true
//                            }
//                        )
                        
                        MotDuJourCardView(mot: SampleData.indescriptible)
                        
                        userStatistics
                        
                        HStack{
                            Text("Lancer une session de révision !")
                        }
                        .foregroundStyle(.fauxBlanc100)
                        .bold()
                        .padding()
                        .frame(width: 300, height: 75)
                        .background(LinearGradient(
                            colors: [.violet100.opacity(0.85),
                                     .violet100,
                                     .bleuIndigo100],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                            
                        
                        // card 3: daily challenge
                        Button(action: {
                            viewModel.showChallengeAlert = true
                        }) {
                            HStack {
                                Text("Défi du jour (\(viewModel.stats.dailyChallengeMinutes) min)")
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
                    .padding(.horizontal, 20)
                    .padding(.bottom, 24)
                }
            }
//            .alert("Origine : \(viewModel.stats.wordOfTheDay)", isPresented: $viewModel.showOriginAlert) {
//                Button("OK", role: .cancel) { }
//            } message: {
//                Text("Du grec ancien brontē (tonnerre) et sauros (lézard).")
//            }
            .alert("Défi du jour", isPresented: $viewModel.showChallengeAlert) {
                Button("Commencer", role: .cancel) { }
            } message: {
                Text("Session rapide de \(viewModel.stats.dailyChallengeMinutes) minutes prête à être reliée aux mini-jeux.")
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
            
            HStack(spacing: 12) {
                StatCircularProgressView(
                    valueText: "\(userProfile.masteredWords.count)/\(userProfile.studyingWords.count)",
                    label: "Mots appris",
                    progress: Double(userProfile.masteredWords.count) / Double(max(userProfile.studyingWords.count, 1)),
                    ringColor: .bleuIndigo100
                )
                
                StatCircularProgressView(
                    valueText: "\(viewModel.stats.retentionPercent)%",
                    label: "Rétention",
                    progress: viewModel.retentionProgress,
                    ringColor: .jade100
                )
                
                StatCircularProgressView(
                    valueText: "\(userProfile.masteredRootsCount)/\(userProfile.studyingRootsCount)",
                    label: "Racines",
                    progress: Double(userProfile.masteredRootsCount) / Double(max(userProfile.studyingRootsCount, 1)),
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

#Preview {
    DashboardView()
        .environment(UserProfile())
}
