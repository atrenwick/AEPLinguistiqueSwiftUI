//
//  DictionnaireViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import Foundation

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

    var filteredMots: [MotClass] {
        guard !isSearchEmpty else {
            return []
        }

        // Ajouter filtres du picker ici
        return SampleData.allMots.filter { mot in
            mot.formeDico.localizedStandardContains(trimmedSearch)
        }
    }
}
