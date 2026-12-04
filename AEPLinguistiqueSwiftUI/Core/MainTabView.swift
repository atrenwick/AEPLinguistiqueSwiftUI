//
//  MainTabView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-04.
//

import SwiftUI

import SwiftUI

enum AppTab: Hashable {
    case dashboard
    case games
    case dictionary
    case settings
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .dashboard
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Tableau de bord", systemImage: "gauge", value: AppTab.dashboard) {
                DashboardView()
            }
            
            Tab("Jeux", systemImage: "gamecontroller", value: AppTab.games) {
                GamesListView()
            }
            
            Tab("Recherche", systemImage: "magnifyingglass", value: AppTab.dictionary) {
                DictionnaireView()
            }
            
            Tab("Paramètres", systemImage: "gear", value: AppTab.settings) {
                Text("Paramètres") // replace with SettingsView()
            }
        }
        .tint(.bleuIndigo100)
    }
}

#Preview {
    MainTabView()
}
