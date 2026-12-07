//
//  MotDetailModelView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 04/12/2026.
//

import Foundation

enum MotDetailSection: String, Identifiable {
    case prefixes = "arrow.backward.to.line"
    case radical = "target"
    case suffixes = "arrow.forward.to.line"

    var id: Self { self }
}

@Observable
final class MotDetailViewModel {

    var selectedSection: MotDetailSection = .radical

    var availableSections: [MotDetailSection] {
        var array: [MotDetailSection] = []
        if !mot.prefixes.isEmpty {
            array.append(.prefixes)
        }

        array.append(.radical)

        if !mot.suffixes.isEmpty {
            array.append(.suffixes)
        }

        return array
    }

    let mot: MotClass
    let selectedExemple: String?

    init(mot: MotClass) {
        self.mot = mot
        self.selectedExemple = mot.exemples.randomElement()
    }

    var parents: [MotClass] {
        var result: [MotClass] = []
        var current = mot.racineMot

        while let parent = current {
            result.append(parent)
            current = parent.racineMot
        }

        return result
    }
    
    func formatPartieDiscours(for mot: MotClass) -> String {
        var definitionText: String = mot.partieDiscours.rawValue
        if let nom = mot as? NomClass {
            definitionText += " " + nom.genre.rawValue
        }
        
        if let verbe = mot as? VerbeClass {
            definitionText += " " + verbe.groupe.rawValue
        }
        
        return definitionText
    }
    
    func formatAffixe(_ affixe: AffixeClass) -> String {
        affixe.type == .prefixe ? "\(affixe.core)-" : "-\(affixe.core)"
    }

}
