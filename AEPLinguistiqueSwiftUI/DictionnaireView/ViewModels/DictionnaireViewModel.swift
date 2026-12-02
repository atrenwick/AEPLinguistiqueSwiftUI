//
//  DictionnaireViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import Foundation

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

@Observable
final class DictionnaireViewModel {

    var pickerValue: Int = 0
    var isToggleSelected: Bool = false
    var searchedString: String = ""

    var trimmedSearch: String {
        searchedString.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var isSearchEmpty: Bool {
        trimmedSearch.isEmpty
    }

    var searchResults: [DictionnaireSearchResult] {
        guard !isSearchEmpty else {
            return []
        }

        var results: [DictionnaireSearchResult] = []

        if pickerValue == 0 || pickerValue == 1 {
            let matchingMots = SampleData.allMots
                .filter { $0.formeDico.localizedStandardContains(trimmedSearch) }
                .map { DictionnaireSearchResult.mot($0) }

            results.append(contentsOf: matchingMots)
        }

        if pickerValue == 0 || pickerValue == 2 {
            let matchingRacines = SampleData.allRacines
                .filter { $0.core.localizedStandardContains(trimmedSearch) }
                .map { DictionnaireSearchResult.racine($0) }

            results.append(contentsOf: matchingRacines)
        }

        return results
    }
}
