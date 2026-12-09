//
//  GamesListView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//

import SwiftUI

struct GamesListView: View {
    @State private var viewModel = GamesListViewModel()
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.fauxBlanc100
                    .ignoresSafeArea()
                
                VStack(spacing: 22) {
                    // Top Header: Title, Streak & Level Badge
                    HStack(spacing: 10) {
//                        Text("Salle de Jeux")
//                            .font(.title)
//                            .fontWeight(.bold)
//                            .foregroundStyle(.navy100)
                        
                        Spacer()
                        
                        HStack(spacing: 4) {
                            Image(systemName: "flame.fill")
                                .font(.caption)
                                .foregroundStyle(.orange)
                            
                            Text("\(viewModel.streakDays) j")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundStyle(.navy100)
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(.white, in: Capsule())
                        .shadow(color: .violet50.opacity(0.3), radius: 3, x: 0, y: 4)
                        
                        Text("Niveau \(viewModel.level)")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(.jade100, in: Capsule())
                            .shadow(color: .violet50.opacity(0.3), radius: 3, x: 0, y: 4)
                    }
                    .padding(.top, 8)
                    
                    // 2x2 Grid of Games
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(viewModel.games) { game in
                            NavigationLink(destination: destinationView(for: game.destination)) {
                                GameCardView(game: game)
                            }
                            .buttonStyle(.plain)
                        }
                    }.shadow(color: .violet50.opacity(0.3), radius: 3, x: 0, y: 4)
                    
                    Spacer()
                    
                    // Weekly Tournament Banner Button
                    Button(action: {
                        viewModel.showTournamentAlert = true
                    }) {
                        HStack(spacing: 16) {
                            Image(systemName: "trophy.fill")
                                .font(.title2)
                                .foregroundStyle(.white)
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Tournoi hebdomadaire")
                                    .font(.headline)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.white)
                                
                                Text(viewModel.tournamentTimeRemaining)
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundStyle(.white.opacity(0.9))
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                        .frame(maxWidth: .infinity)
                        .background(.bleuIndigo100, in: RoundedRectangle(cornerRadius: 16))
                        .shadow(color: .bleuIndigo100.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .padding(.bottom, 12)
                }
                .navigationTitle("Salle de jeux")
                .padding(.horizontal, 20)
            }
            .alert("Tournoi hebdomadaire", isPresented: $viewModel.showTournamentAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Temps restant avant la fin du tournoi : \(viewModel.tournamentTimeRemaining).")
            }
        }
    }
    
    @ViewBuilder
    private func destinationView(for destination: GameDestinationType) -> some View {
        switch destination {
        case .flashcards:
            FlashcardView2()
        case .morphoForge:
            MorphoForgeGameView()
//            Text("Morpho-Forge (à venir)")
//                .font(.title2)
//                .foregroundStyle(.navy100)
        case .synonyms:
            Text("L'Intrus (à venir)")
                .font(.title2)
                .foregroundStyle(.navy100)
//            if let round = IntrusGameViewModel.prepareOneIntrusGameRound().first {
//                IntrusGameMainView(dataForRound: round)
//            } else {
//                Text("Synonymes")
//            }
        case .intruder:
            IntrusGameLauncherView()
        }
    }
}




#Preview {
    @Previewable @State var previewUserProfile: UserProfile = UserProfile()
    TabView {
        Tab("Tableau de bord", systemImage: "gauge") {
            DashboardView().environment(previewUserProfile)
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
