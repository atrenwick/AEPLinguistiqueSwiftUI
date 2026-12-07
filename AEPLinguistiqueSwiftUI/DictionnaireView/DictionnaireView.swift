//
//  DictionnaireView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//

import SwiftUI

struct DictionnaireView: View {

    @State private var dvm = DictionnaireViewModel()

    var body: some View {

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

                    if let state = dvm.unavailableState {
                        DictionnaireUnavailableView(searchState: state)
                    } else {
                        ScrollView {
                            LazyVStack {
                                ForEach(dvm.searchResults) { result in
                                    switch result {
                                    case .mot(let mot):
                                        NavigationLink {
                                            MotDetailView(mot: mot)

                                        } label: {
                                            DictionnaireMotCardView(
                                                motTitle:
                                                    dvm.motCardTitleFormat(
                                                        for: mot
                                                    )
                                            )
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
    DictionnaireView()
}
