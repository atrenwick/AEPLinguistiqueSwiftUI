//
//  LanguagesMapView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-04.
// 
// Partie commencée par Eugenia, mais non aboutie suite à son départ
//
//import SwiftUI
//
//struct LanguagesMapView: View {
//    @State private var viewModel = LanguagesMapViewModel()
//    
//    var body: some View {
//        ZStack {
//            Color.fauxBlanc100
//                .ignoresSafeArea()
//            
//            ScrollView {
//                VStack(alignment: .leading, spacing: 18) {
//                    // Header Title
//                    Text("Carte des Langues")
//                        .font(.title2)
//                        .fontWeight(.bold)
//                        .foregroundStyle(.navy100)
//                        .padding(.top, 8)
//                    
//                    // Search Bar
//                    HStack(spacing: 10) {
//                        Image(systemName: "magnifyingglass")
//                            .foregroundStyle(.navy100.opacity(0.5))
//                        
//                        TextField("Rechercher un mot...", text: $viewModel.searchText)
//                            .font(.subheadline)
//                            .foregroundStyle(.navy100)
//                        
//                        if !viewModel.searchText.isEmpty {
//                            Button(action: { viewModel.searchText = "" }) {
//                                Image(systemName: "xmark.circle.fill")
//                                    .foregroundStyle(.navy100.opacity(0.4))
//                            }
//                        }
//                    }
//                    .padding(.horizontal, 14)
//                    .padding(.vertical, 10)
//                    .background(.white, in: RoundedRectangle(cornerRadius: 12))
//                    .overlay(
//                        RoundedRectangle(cornerRadius: 12)
//                            .stroke(.navy100.opacity(0.12), lineWidth: 1)
//                    )
//                    
//                    // Interactive Map & Etymology Tree
//                    EtymologyBranchDiagramView(entry: viewModel.currentEntry)
//                    
//                    // Quick Filters Section
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Filtres rapides")
//                            .font(.subheadline)
//                            .fontWeight(.bold)
//                            .foregroundStyle(.navy100)
//                        
//                        ScrollView(.horizontal, showsIndicators: false) {
//                            HStack(spacing: 12) {
//                                ForEach(LanguageFamilyFilter.allCases) { family in
//                                    LanguageFamilyFilterCardView(
//                                        family: family,
//                                        isSelected: viewModel.selectedFamily == family,
//                                        action: {
//                                            viewModel.toggleFamilyFilter(family)
//                                        }
//                                    )
//                                }
//                            }
//                            .padding(.vertical, 2)
//                        }
//                    }
//                    
//                    // Recent Discoveries Section
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Dernières découvertes")
//                            .font(.subheadline)
//                            .fontWeight(.bold)
//                            .foregroundStyle(.navy100)
//                        
//                        ForEach(viewModel.entries) { entry in
//                            Button(action: {
//                                viewModel.selectDiscovery(entry)
//                            }) {
//                                HStack {
//                                    VStack(alignment: .leading, spacing: 3) {
//                                        Text(entry.searchWord)
//                                            .font(.subheadline)
//                                            .fontWeight(.bold)
//                                            .foregroundStyle(.navy100)
//                                        
//                                        Text(entry.rootLabel)
//                                            .font(.caption)
//                                            .foregroundStyle(.navy100.opacity(0.7))
//                                    }
//                                    
//                                    Spacer()
//                                    
//                                    Text(entry.family.rawValue)
//                                        .font(.caption2)
//                                        .fontWeight(.semibold)
//                                        .foregroundStyle(.bleuIndigo100)
//                                        .padding(.horizontal, 10)
//                                        .padding(.vertical, 4)
//                                        .background(.bleuIndigo15, in: Capsule())
//                                    
//                                    Image(systemName: "chevron.right")
//                                        .font(.caption)
//                                        .foregroundStyle(.navy100.opacity(0.5))
//                                }
//                                .padding(14)
//                                .background(.white, in: RoundedRectangle(cornerRadius: 12))
//                                .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
//                            }
//                            .buttonStyle(.plain)
//                        }
//                    }
//                }
//                .padding(.horizontal, 20)
//                .padding(.bottom, 24)
//            }
//        }
//    }
//}
//
//#Preview {
//    NavigationStack {
//        LanguagesMapView()
//    }
//}
