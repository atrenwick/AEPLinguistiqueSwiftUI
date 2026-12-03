//
//  DashboardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import SwiftUI

struct DashboardView: View {
    @State private var viewModel = DashboardViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.fauxBlanc100
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // top header: avatar, greeting & streak
                        HStack(spacing: 12) {
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 38, height: 38)
                                .foregroundStyle(.navy100)
                            
                            Text("Bonjour, \(viewModel.stats.userName) !")
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundStyle(.navy100)
                            
                            Spacer()
                            
                            HStack(spacing: 5) {
                                Image(systemName: "flame.fill")
                                    .font(.caption)
                                    .foregroundStyle(.orange)
                                
                                Text("\(viewModel.stats.streakDays) j")
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.navy100)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(.white, in: Capsule())
                            .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
                        }
                        .padding(.top, 8)
                        
                        // card 1: word of the day
                        WordOfTheDayCardView(
                            word: viewModel.stats.wordOfTheDay,
                            morphemes: viewModel.stats.morphemes,
                            onExploreTap: {
                                viewModel.showOriginAlert = true
                            }
                        )
                        
                        // card 2: statistics
                        VStack(alignment: .leading, spacing: 18) {
                            Text("Vos statistiques")
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundStyle(.navy100)
                            
                            HStack(spacing: 12) {
                                StatCircularProgressView(
                                    valueText: "\(viewModel.stats.learnedWordsCount)",
                                    label: "mots appris",
                                    progress: viewModel.learnedWordsProgress,
                                    ringColor: .bleuIndigo100
                                )
                                
                                StatCircularProgressView(
                                    valueText: "\(viewModel.stats.retentionPercent)%",
                                    label: "rétention",
                                    progress: viewModel.retentionProgress,
                                    ringColor: .jade100
                                )
                                
                                StatCircularProgressView(
                                    valueText: "\(viewModel.stats.rootsCount)",
                                    label: "racines",
                                    progress: viewModel.rootsProgress,
                                    ringColor: .violet100
                                )
                            }
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.white, in: RoundedRectangle(cornerRadius: 18))
                        .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
                        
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
            .alert("Origine : \(viewModel.stats.wordOfTheDay)", isPresented: $viewModel.showOriginAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Du grec ancien brontē (tonnerre) et sauros (lézard).")
            }
            .alert("Défi du jour", isPresented: $viewModel.showChallengeAlert) {
                Button("Commencer", role: .cancel) { }
            } message: {
                Text("Session rapide de \(viewModel.stats.dailyChallengeMinutes) minutes prête à être reliée aux mini-jeux.")
            }
        }
    }
}

#Preview {
    TabView {
        Tab("Tableau de bord", systemImage: "gauge") {
            DashboardView()
        }
        Tab("Jeux", systemImage: "gamecontroller") {
            GamesListView()
        }
        Tab("Recherche", systemImage: "magnifyingglass") {
            Text("Dictionnaire")
        }
        Tab("Paramètres", systemImage: "gear") {
            Text("Paramètres")
        }
    }
    .tint(.bleuIndigo100)
}
