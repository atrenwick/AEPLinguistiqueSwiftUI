//
//  DictionnaireView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//

import SwiftUI

struct DictionnaireView: View {

//    @Environment(DictionnaireViewModel.self) var dvm
    
    @State private var dvm = DictionnaireViewModel()

    var body: some View {

        @Bindable var dvm = dvm

        NavigationStack {

            // TODO: Enlever Zstack + couleur après installation TabView
            ZStack {
                Color.fauxBlanc100.ignoresSafeArea()

                VStack {
                    DictionnairePickerView(
                        pickerValue: $dvm.pickerValue,
                        isToggleSelected: $dvm.isToggleSelected
                    )
                    .padding(.vertical)

                    if dvm.isSearchEmpty {
                        DictionnaireUnavailableView(searchState: .noSearch)
                    } else if dvm.searchResults.isEmpty {
                        DictionnaireUnavailableView(searchState: .noMatch)
                    } else {
                        ScrollView {
                            LazyVStack {
                                ForEach(dvm.searchResults) { result in
                                    switch result {
                                    case .mot(let mot):
                                        NavigationLink {
                                            MotDetailView(mot: mot)
                                            
                                        } label: {
                                            DictionnaireMotCardView(mot: mot)
                                        }
                                    case .racine(let racine):
                                        DictionnaireRacineCardView(
                                            racine: racine
                                        )
                                    }
                                }
                            }
                        }
                    }

                    Spacer()

                }
                .padding(.horizontal)
                .navigationTitle("Recherche")
                .searchable(text: $dvm.searchedString)
            }
        }
    }
}

#Preview {
    TabView {
        Tab("Recherche", systemImage: "magnifyingglass") {
            NavigationStack {
                DictionnaireView()
                    .environment(DictionnaireViewModel())
            }
        }
    }
}
