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

    // Forme ditionnaire = mot de base
    var formeDico: String

    // Racine si pas un mot français (colorer -> color-)
    var racineMorph: RacineMorphClass? = nil

    // Racine si mot français (coloriage -> colorier)
    var racineMot: MotClass? = nil

    // Array pour les préfixes
    var prefixe: [AffixeClass] = []

    // Array pour les suffixes
    var suffixe: [AffixeClass] = []

    // Partie du discours / "catégorie grammaticale" - nom, verbe, adjectif etc.
    var partieDiscours: PartieDiscoursEnum

    // Définition, dans le cas où plusieurs définitions
    var definition: [String]

    // Array pour les mots apparantés français
    var motsApparantesFR: [MotClass] = []

    // Array pour les synonymes
    var synonymes: [MotClass] = []

    // Array pour les antonymes
    var antonymes: [MotClass] = []

    // Array pour les mots apparantés étrangés
    var motsApparantesWO: [String] = []

    // Note pour infos qui rentrent pas dans les variables au-dessus
    var note: String = ""

    // Array pour exemples
    var exemples: [String] = []

    // Bool pour intégrer à la liste d'apprentissage de l'user
    var isLearned: Bool = false

    init(
        formeDico: String,
        racineMorph: RacineMorphClass? = nil,
        racineMot: MotClass? = nil,
        prefixe: [AffixeClass] = [],
        suffixe: [AffixeClass] = [],
        partieDiscours: PartieDiscoursEnum,
        definition: [String],
        motsApparantesFR: [MotClass] = [],
        synonymes: [MotClass] = [],
        antonymes: [MotClass] = [],
        motsApparantesWO: [String] = [],
        note: String = "",
        exemples: [String] = [],
        isLearned: Bool = false
    ) {
        self.formeDico = formeDico
        self.racineMorph = racineMorph
        self.racineMot = racineMot
        self.prefixe = prefixe
        self.suffixe = suffixe
        self.partieDiscours = partieDiscours
        self.definition = definition
        self.motsApparantesFR = motsApparantesFR
        self.synonymes = synonymes
        self.antonymes = antonymes
        self.motsApparantesWO = motsApparantesWO
        self.note = note
        self.exemples = exemples
        self.isLearned = isLearned
    }
}

// MARK: - Protocols

protocol Pluriel: AnyObject {
    var formePlu: String { get set }
}

// MARK: - Classes filles (nom / adjectif)

class NomClass: MotClass, Pluriel {

    // Genre du nom : féminin, masculin ou épicène (= peut être les deux, comme "enfant")
    var genre: GenreEnum

    // Forme plurielle du mot pour afficher dans le dictionnaire
    var formePlu: String

    init(
        formeDico: String,
        racineMorph: RacineMorphClass? = nil,
        racineMot: MotClass? = nil,
        prefixe: [AffixeClass] = [],
        suffixe: [AffixeClass] = [],
        definition: [String],
        motsApparantesFR: [MotClass] = [],
        synonymes: [MotClass] = [],
        antonymes: [MotClass] = [],
        motsApparantesWO: [String] = [],
        note: String = "",
        exemples: [String] = [],
        isLearned: Bool = false,
        genre: GenreEnum,
        formePluriel: String
    ) {
        self.genre = genre
        self.formePlu = formePluriel
        super.init(
            formeDico: formeDico,
            racineMorph: racineMorph,
            racineMot: racineMot,
            prefixe: prefixe,
            suffixe: suffixe,
            partieDiscours: .nom,
            definition: definition,
            motsApparantesFR: motsApparantesFR,
            synonymes: synonymes,
            antonymes: antonymes,
            motsApparantesWO: motsApparantesWO,
            note: note,
            exemples: exemples,
            isLearned: isLearned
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
        racineMorph: RacineMorphClass? = nil,
        racineMot: MotClass? = nil,
        prefixe: [AffixeClass] = [],
        suffixe: [AffixeClass] = [],
        definition: [String],
        motsApparantesFR: [MotClass] = [],
        synonymes: [MotClass] = [],
        antonymes: [MotClass] = [],
        motsApparantesWO: [String] = [],
        note: String = "",
        exemples: [String] = [],
        isLearned: Bool = false,
        formePlu: String,
        formeFem: String,
        formeFemPlu: String
    ) {
        self.formePlu = formePlu
        self.formeFem = formeFem
        self.formeFemPlu = formeFemPlu
        super.init(
            formeDico: formeDico,
            racineMorph: racineMorph,
            racineMot: racineMot,
            prefixe: prefixe,
            suffixe: suffixe,
            partieDiscours: .adjectif,
            definition: definition,
            motsApparantesFR: motsApparantesFR,
            synonymes: synonymes,
            antonymes: antonymes,
            motsApparantesWO: motsApparantesWO,
            note: note,
            exemples: exemples,
            isLearned: isLearned
        )
    }
}
