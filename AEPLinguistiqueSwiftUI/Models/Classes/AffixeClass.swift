//
//  AffixeClasse.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//

import Foundation

class AffixeClasse {

    // Forme de base de l'affixe
    var core: String

    // Variations de l'affixe
    var variations: [String]

    // Type d'affixe : préfixe ou suffixe
    var type: AffixeEnum

    // Sens de l'affixe (array au cas où plusieurs)
    var sens: [String]

    init(core: String, variations: [String], type: AffixeEnum, sens: [String]) {
        self.core = core
        self.variations = variations
        self.type = type
        self.sens = sens
    }

}
