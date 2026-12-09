//
//  DictionnaireView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//
// ROMAIN CONFRERE

import SwiftUI

struct DictionnaireView: View {

    // MARK: - Properties

    @State private var dvm = DictionnaireViewModel()

    // MARK: - Body

    var body: some View {

        NavigationStack {

            VStack {
                DicoPickerView(
                    pickerValue: $dvm.pickerValue
                )
                .padding(.vertical)

                if let state = dvm.unavailableState {
                    DicoUnavailableView(searchState: state)
                } else {
                    resultsList
                }

                Spacer()

            }
            .padding(.horizontal)
            .navigationTitle("Dictionnaire")
            .searchable(text: $dvm.searchedString, prompt: "Rechercher")
        }
    }

    // MARK: - Subviews

    private var resultsList: some View {
        ScrollView {
            LazyVStack {
                ForEach(dvm.searchResults) { result in
                    switch result {
                    case .mot(let mot):
                        NavigationLink {
                            MotDetailView(mot: mot)

                        } label: {
                            DicoMotCardView(
                                motTitle:
                                    dvm.motCardTitleFormat(
                                        for: mot
                                    )
                            )
                        }
                    case .racine(let racine):

                        // TODO: Add link here
                        DicoRacineCardView(
                            racine: racine
                        )
                    }
                }
            }
        }
    }
}

#Preview {
    DictionnaireView()
}
