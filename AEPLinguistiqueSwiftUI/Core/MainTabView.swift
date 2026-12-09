//
//  MainTabView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-04.
//
// Polished by RC on 2026-12-08
// And polished a bit more by AR to make tab bar with for-each

import SwiftUI

// MARK: - Tab Type

enum AppTab: String, Identifiable, CaseIterable, Hashable {
    var id: Self { self }
    case dashboard
    case games
    case dictionary
    case settings
    
    var image: String {
        switch self {
            case .dashboard: "gauge"
            case .games: "gamecontroller"
            case .dictionary: "magnifyingglass"
            case .settings: "gear"
        }
    }

    var title: String {
        switch self {
            case .dashboard: "Dashboard"
            case .games: "Jeux"
            case .dictionary: "Dictionnaire"
            case .settings: "Paramètres"
        }
    }
    @ViewBuilder
    var destination: some View{
        switch self {
            case .dashboard: DashboardView()
            case .games: GamesListView()
            case .dictionary: DictionnaireView()
            case .settings: SettingsView()

        }
    }

}

struct MainTabView: View {

    // MARK: - Properties

    @State private var selectedTab: AppTab = .dashboard
    @State private var userProfile = UserProfile()

    // MARK: - Body

    var body: some View {
        TabView(selection: $selectedTab) {
            
            ForEach(AppTab.allCases){tab in
                Tab(
                    tab.title,
                    systemImage: tab.image,
                    value: tab){tab.destination}
            }
        }
        .environment(userProfile)
    }
}

#Preview {
    MainTabView()
}


