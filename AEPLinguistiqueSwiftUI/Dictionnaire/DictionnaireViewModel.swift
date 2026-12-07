//
//  DictionnaireViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//
// ROMAIN CONFRERE

import Foundation

// MARK: - Search types

enum DictionnaireSearchResult: Identifiable {
    case mot(MotClass)
    case racine(RacineMorphClass)

    var id: String {
        switch self {
        case .mot(let mot):
            return "mot-\(mot.id.uuidString)"
        case .racine(let racine):
            return "racine-\(racine.core)"
        }
    }
}

enum DictionnaireFilter: String, CaseIterable, Identifiable {
    case totalite = "Totalité"
    case mots = "Mots"
    case racines = "Racines"

    var id: Self { self }
}

@Observable
final class DictionnaireViewModel {

    // MARK: - Stored Properties

    var pickerValue: DictionnaireFilter = .totalite
    var searchedString: String = ""
    
    // TODO: Check is usable
    var isToggleSelected: Bool = false

    // MARK: - Computed Properties

    private var trimmedSearch: String {
        searchedString.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var isSearchEmpty: Bool {
        trimmedSearch.isEmpty
    }

    var searchResults: [DictionnaireSearchResult] {
        guard !isSearchEmpty else {
            return []
        }

        var results: [DictionnaireSearchResult] = []

        if pickerValue == .totalite || pickerValue == .mots {
            let matchingMots = SampleData.allMots
                .filter {
                    $0.formeDico.localizedStandardContains(trimmedSearch)
                }
                .map { DictionnaireSearchResult.mot($0) }

            results.append(contentsOf: matchingMots)
        }

        if pickerValue == .totalite || pickerValue == .racines {
            let matchingRacines = SampleData.allRacines
                .filter { $0.core.localizedStandardContains(trimmedSearch) }
                .map { DictionnaireSearchResult.racine($0) }

            results.append(contentsOf: matchingRacines)
        }

        return results
    }

    var unavailableState: ContentUnavailableDisplay? {
        if isSearchEmpty { return .noSearch }
        if searchResults.isEmpty { return .noMatch }
        return nil
    }

    // MARK: - Formatting methods

    // Nom -> singulier, pluriel
    // Adjectif -> masculin, féminin
    // Autre -> formeDico
    func motCardTitleFormat(for mot: MotClass) -> String {
        if let nom = mot as? NomClass {
            return nom.formeDico + ", " + nom.formePlu
        } else if let adj = mot as? AdjectifClass {
            return adj.formeDico != adj.formeFem
                ? adj.formeDico + ", " + adj.formeFem : adj.formeDico
        } else {
            return mot.formeDico
        }
    }

}
