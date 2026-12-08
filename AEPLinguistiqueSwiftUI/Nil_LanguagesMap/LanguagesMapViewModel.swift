//
//  LanguagesMapViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-04.
//
// Partie commencée par Eugenia, mais non aboutie suite à son départ
//
//import Foundation
//
//import CoreLocation
//
//@Observable
//final class LanguagesMapViewModel {
//    var searchText: String = ""
//    var selectedFamily: LanguageFamilyFilter? = .romance
//    var selectedEntryIndex: Int = 0
//    
//    let entries: [EtymologyMapEntry] = [
//        EtymologyMapEntry(
//            searchWord: "Nuit",
//            rootLabel: "Latin : noctem",
//            family: .romance,
//            branches: [
//                CognateBranchItem(languageCode: "FR", word: "Nuit", isIndirect: false),
//                CognateBranchItem(languageCode: "ES", word: "Noche", isIndirect: false),
//                CognateBranchItem(languageCode: "IT", word: "Notte", isIndirect: false),
//                CognateBranchItem(languageCode: "EN", word: "Germanic", isIndirect: true)
//            ],
//            coordinates: [
//                CLLocationCoordinate2D(latitude: 46.6, longitude: 2.2),   // France
//                CLLocationCoordinate2D(latitude: 40.4, longitude: -3.7),  // Spain
//                CLLocationCoordinate2D(latitude: 41.9, longitude: 12.5)   // Italy
//            ]
//        ),
//        EtymologyMapEntry(
//            searchWord: "Couleur",
//            rootLabel: "Latin : colorem",
//            family: .romance,
//            branches: [
//                CognateBranchItem(languageCode: "FR", word: "Couleur", isIndirect: false),
//                CognateBranchItem(languageCode: "ES", word: "Color", isIndirect: false),
//                CognateBranchItem(languageCode: "IT", word: "Colore", isIndirect: false),
//                CognateBranchItem(languageCode: "EN", word: "Colour", isIndirect: true)
//            ],
//            coordinates: [
//                CLLocationCoordinate2D(latitude: 46.6, longitude: 2.2),
//                CLLocationCoordinate2D(latitude: 40.4, longitude: -3.7),
//                CLLocationCoordinate2D(latitude: 41.9, longitude: 12.5)
//            ]
//        ),
//        EtymologyMapEntry(
//            searchWord: "Lumière",
//            rootLabel: "Latin : lumin-",
//            family: .romance,
//            branches: [
//                CognateBranchItem(languageCode: "FR", word: "Lumière", isIndirect: false),
//                CognateBranchItem(languageCode: "ES", word: "Lumbre", isIndirect: false),
//                CognateBranchItem(languageCode: "IT", word: "Lume", isIndirect: false),
//                CognateBranchItem(languageCode: "EN", word: "Luminous", isIndirect: true)
//            ],
//            coordinates: [
//                CLLocationCoordinate2D(latitude: 46.6, longitude: 2.2),
//                CLLocationCoordinate2D(latitude: 40.4, longitude: -3.7),
//                CLLocationCoordinate2D(latitude: 41.9, longitude: 12.5)
//            ]
//        )
//    ]
//    
//    var currentEntry: EtymologyMapEntry {
//        if !searchText.trimmingCharacters(in: .whitespaces).isEmpty,
//           let match = entries.first(where: {
//               $0.searchWord.localizedCaseInsensitiveContains(searchText) ||
//               $0.rootLabel.localizedCaseInsensitiveContains(searchText)
//           }) {
//            return match
//        }
//        return entries[selectedEntryIndex]
//    }
//    
//    func toggleFamilyFilter(_ family: LanguageFamilyFilter) {
//        if selectedFamily == family {
//            selectedFamily = nil
//        } else {
//            selectedFamily = family
//        }
//    }
//    
//    func selectDiscovery(_ entry: EtymologyMapEntry) {
//        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
//            selectedEntryIndex = index
//            searchText = ""
//        }
//    }
//}
