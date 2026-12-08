//
//  MotDetailViewModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 04/12/2026.
//
// ROMAIN CONFRERE

import Foundation

// MARK: - Section Type

enum MotDetailSection: String, Identifiable {
    case prefixes = "préfixe"
    case radical = "base"
    case suffixes = "suffixe"

    var id: Self { self }

    var logo: String {
        switch self {
        case .prefixes:
            return "arrow.backward.to.line"

        case .radical:
            return "target"

        case .suffixes:
            return "arrow.forward.to.line"
        }
    }
}

@Observable
final class MotDetailViewModel {

    // MARK: - Properties

    let mot: MotClass
    let selectedExemple: String?
    var selectedSection: MotDetailSection = .radical

    // MARK: - Init

    init(mot: MotClass) {
        self.mot = mot
        self.selectedExemple = mot.exemples.randomElement()
    }

    // MARK: - Computed properties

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

    // MARK: - Function for root chain

    var parents: [MotClass] {
        var result: [MotClass] = []
        var current = mot.racineMot

        while let parent = current {
            result.append(parent)
            current = parent.racineMot
        }

        return result
    }

    // MARK: - Formatting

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
