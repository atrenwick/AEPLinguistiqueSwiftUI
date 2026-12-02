//
//  AffixeClass.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//

import Foundation

class AffixeClass: Identifiable {
    
    var id: UUID = UUID()

    // Forme de base de l'affixe
    var core: String

    // Variations de l'affixe
    var variations: [String]

    // Type d'affixe : préfixe ou suffixe
    var type: AffixeEnum

    // Sens de l'affixe (array au cas où plusieurs)
    var sens: [String]

    // Origine de l'affixe
    var origine: String

    init(
        core: String,
        variations: [String],
        type: AffixeEnum,
        sens: [String],
        origine: String
    ) {
        self.core = core
        self.variations = variations
        self.type = type
        self.sens = sens
        self.origine = origine
    }

}
