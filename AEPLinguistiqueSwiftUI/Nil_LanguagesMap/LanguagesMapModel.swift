//
//  LanguagesMapModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-04.
//
// Partie commencée par Eugenia, mais non aboutie suite à son départ
//
//import Foundation
//
//import Foundation
//import CoreLocation
//
//enum LanguageFamilyFilter: String, CaseIterable, Identifiable {
//    case romance = "Romance"
//    case germanic = "Germanique"
//    case semitic = "Sémitique"
//    case hellenic = "Hellénique"
//    
//    var id: String { rawValue }
//    
//    var iconName: String {
//        switch self {
//        case .romance: return "point.3.connected.trianglepath.dotted"
//        case .germanic: return "gearshape"
//        case .semitic: return "staroflife"
//        case .hellenic: return "building.columns"
//        }
//    }
//}
//
//struct CognateBranchItem: Identifiable {
//    let id = UUID()
//    let languageCode: String
//    let word: String
//    let isIndirect: Bool
//}
//
//struct EtymologyMapEntry: Identifiable {
//    let id = UUID()
//    let searchWord: String
//    let rootLabel: String
//    let family: LanguageFamilyFilter
//    let branches: [CognateBranchItem]
//    let coordinates: [CLLocationCoordinate2D]
//}
