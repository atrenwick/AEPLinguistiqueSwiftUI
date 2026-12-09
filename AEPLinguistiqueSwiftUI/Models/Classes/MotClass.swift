//
//  MotClass.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//

import Foundation

// MARK: - Classe mère

class MotClass: Identifiable {
    let id = UUID()

    // Ce mot peut-il être le mot du jour :
    var isWotdEligible: Bool? = nil

    // Forme dictionnaire = mot de base
    var formeDico: String
    
    // Radical à afficher dans MotDetail
    var radical: String? = nil

    // Racine si pas un mot français (colorer -> color-)
    var racineMorph: RacineMorphClass? = nil

    // Racine si mot français (coloriage -> colorier)
    var racineMot: MotClass? = nil

    // Array pour les préfixes
    var prefixes: [AffixeClass] = []

    // Array pour les suffixes
    var suffixes: [AffixeClass] = []

    // Partie du discours / "catégorie grammaticale" - nom, verbe, adjectif etc.
    var partieDiscours: PartieDiscoursEnum

    // Définition, dans le cas où plusieurs définitions
    var definitions: [String]

    // Array pour les mots apparentés français
    var motsApparentesFR: [MotClass] = []

    // Array pour les synonymes
    var synonymes: [MotClass] = []

    // Array pour les antonymes
    var antonymes: [MotClass] = []

    // Array pour les mots apparentés étrangers
    var motsApparentesWO: [String] = []

    // Note pour infos qui rentrent pas dans les variables au-dessus
    var note: String = ""

    // Array pour exemples
    var exemples: [String] = []

    // Bool pour intégrer à la liste d'apprentissage de l'user
    var isStudying: Bool = false

    // Transcription phonétique (API)
    var phonetique: String? = nil

    // Thème ou catégorie sémantique (ex. "Nature et environnement", "Chapeau")
    var categorie: String? = nil

    // Niveau de difficulté pour les mini-jeux
    var niveau: SynonymLevel? = nil
    
    // Score d'apprentissage du mot + Bool (>= 3, le mot est appris)
    var correctAnswersCount: Int = 0
    var isMastered: Bool { correctAnswersCount >= 3 }

    init(
        formeDico: String,
        radical: String? = nil,
        racineMorph: RacineMorphClass? = nil,
        racineMot: MotClass? = nil,
        prefixes: [AffixeClass] = [],
        suffixes: [AffixeClass] = [],
        partieDiscours: PartieDiscoursEnum,
        definitions: [String],
        motsApparentesFR: [MotClass] = [],
        synonymes: [MotClass] = [],
        antonymes: [MotClass] = [],
        motsApparentesWO: [String] = [],
        note: String = "",
        exemples: [String] = [],
        isStudying: Bool = false,
        phonetique: String? = nil,
        categorie: String? = nil,
        niveau: SynonymLevel? = nil,
        isWotdEligible: Bool? = nil

    ) {
        self.formeDico = formeDico
        self.radical = radical
        self.racineMorph = racineMorph
        self.racineMot = racineMot
        self.prefixes = prefixes
        self.suffixes = suffixes
        self.partieDiscours = partieDiscours
        self.definitions = definitions
        self.motsApparentesFR = motsApparentesFR
        self.synonymes = synonymes
        self.antonymes = antonymes
        self.motsApparentesWO = motsApparentesWO
        self.note = note
        self.exemples = exemples
        self.isStudying = isStudying
        self.phonetique = phonetique
        self.categorie = categorie
        self.niveau = niveau
        self.isWotdEligible = isWotdEligible

    }
}

// MARK: - Protocols

protocol Pluriel: AnyObject {
    var formePlu: String { get set }
}

// MARK: - Classes filles (nom / adjectif / verbe)

class NomClass: MotClass, Pluriel {

    // Genre du nom : féminin, masculin ou épicène (= peut être les deux, comme "enfant")
    var genre: GenreEnum

    // Forme plurielle du mot pour afficher dans le dictionnaire
    var formePlu: String

    init(
        formeDico: String,
        radical: String? = nil,
        racineMorph: RacineMorphClass? = nil,
        racineMot: MotClass? = nil,
        prefixes: [AffixeClass] = [],
        suffixes: [AffixeClass] = [],
        definitions: [String],
        motsApparentesFR: [MotClass] = [],
        synonymes: [MotClass] = [],
        antonymes: [MotClass] = [],
        motsApparentesWO: [String] = [],
        note: String = "",
        exemples: [String] = [],
        isStudying: Bool = false,
        genre: GenreEnum,
        formePlu: String,
        phonetique: String? = nil,
        categorie: String? = nil,
        niveau: SynonymLevel? = nil,
        isWotdEligible: Bool? = nil

    ) {
        self.genre = genre
        self.formePlu = formePlu
        super.init(
            formeDico: formeDico,
            radical: radical,
            racineMorph: racineMorph,
            racineMot: racineMot,
            prefixes: prefixes,
            suffixes: suffixes,
            partieDiscours: .nom,
            definitions: definitions,
            motsApparentesFR: motsApparentesFR,
            synonymes: synonymes,
            antonymes: antonymes,
            motsApparentesWO: motsApparentesWO,
            note: note,
            exemples: exemples,
            isStudying: isStudying,
            phonetique: phonetique,
            categorie: categorie,
            niveau: niveau,
            isWotdEligible: isWotdEligible

        )
    }
}

class AdjectifClass: MotClass, Pluriel {

    // Formes du mots à afficher dans le dictionnaire, peut-être dans des jeux
    var formePlu: String
    var formeFem: String
    var formeFemPlu: String

    init(
        formeDico: String,
        radical: String? = nil,
        racineMorph: RacineMorphClass? = nil,
        racineMot: MotClass? = nil,
        prefixes: [AffixeClass] = [],
        suffixes: [AffixeClass] = [],
        definitions: [String],
        motsApparentesFR: [MotClass] = [],
        synonymes: [MotClass] = [],
        antonymes: [MotClass] = [],
        motsApparentesWO: [String] = [],
        note: String = "",
        exemples: [String] = [],
        isStudying: Bool = false,
        formePlu: String,
        formeFem: String,
        formeFemPlu: String,
        phonetique: String? = nil,
        categorie: String? = nil,
        niveau: SynonymLevel? = nil,
        isWotdEligible: Bool? = nil

    ) {
        self.formePlu = formePlu
        self.formeFem = formeFem
        self.formeFemPlu = formeFemPlu
        super.init(
            formeDico: formeDico,
            radical: radical,
            racineMorph: racineMorph,
            racineMot: racineMot,
            prefixes: prefixes,
            suffixes: suffixes,
            partieDiscours: .adjectif,
            definitions: definitions,
            motsApparentesFR: motsApparentesFR,
            synonymes: synonymes,
            antonymes: antonymes,
            motsApparentesWO: motsApparentesWO,
            note: note,
            exemples: exemples,
            isStudying: isStudying,
            phonetique: phonetique,
            categorie: categorie,
            niveau: niveau,
            isWotdEligible: isWotdEligible

        )
    }
}

class VerbeClass: MotClass {
    var groupe: GroupeVerbalEnum

    init(
        formeDico: String,
        radical: String? = nil,
        racineMorph: RacineMorphClass? = nil,
        racineMot: MotClass? = nil,
        prefixes: [AffixeClass] = [],
        suffixes: [AffixeClass] = [],
        definitions: [String],
        motsApparentesFR: [MotClass] = [],
        synonymes: [MotClass] = [],
        antonymes: [MotClass] = [],
        motsApparentesWO: [String] = [],
        note: String = "",
        exemples: [String] = [],
        isStudying: Bool = false,
        groupe: GroupeVerbalEnum,
        phonetique: String? = nil,
        categorie: String? = nil,
        niveau: SynonymLevel? = nil,
        isWotdEligible: Bool? = nil
        
    ) {
        self.groupe = groupe
        super.init(
            formeDico: formeDico,
            radical: radical,
            racineMorph: racineMorph,
            racineMot: racineMot,
            prefixes: prefixes,
            suffixes: suffixes,
            partieDiscours: .verbe,
            definitions: definitions,
            motsApparentesFR: motsApparentesFR,
            synonymes: synonymes,
            antonymes: antonymes,
            motsApparentesWO: motsApparentesWO,
            note: note,
            exemples: exemples,
            isStudying: isStudying,
            phonetique: phonetique,
            categorie: categorie,
            niveau: niveau,
            isWotdEligible: isWotdEligible
        )
    }
}
