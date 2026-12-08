//
//  MainTabView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-04.
//
// Polished by RC on 2026-12-08

import SwiftUI

// MARK: - Tab Type

enum AppTab: Hashable {
    case dashboard
    case games
    case dictionary
    case settings
}

struct MainTabView: View {

    // MARK: - Properties

    @State private var selectedTab: AppTab = .dashboard
    @State private var userProfile = UserProfile()

    // MARK: - Body

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab(
                "Dashboard",
                systemImage: "gauge",
                value: AppTab.dashboard
            ) {
                DashboardView()
            }

            Tab("Jeux", systemImage: "gamecontroller", value: AppTab.games) {
                GamesListView()
            }

            Tab(
                "Recherche",
                systemImage: "magnifyingglass",
                value: AppTab.dictionary
            ) {
                DictionnaireView()
            }

            Tab("Paramètres", systemImage: "gear", value: AppTab.settings) {
                SettingsView()
            }
        }
        .environment(userProfile)
    }
}

#Preview {
    MainTabView()
}
