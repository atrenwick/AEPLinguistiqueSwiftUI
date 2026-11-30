//
//  MotClass.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//

import Foundation

// TODO: Classes filles pour verbes, adverbes, pronoms, déterminants, coordonnants et subordonnants


// MARK: - Classe mère

class MotClass {
    var formeDico: String
    var racineMorph: RacineMorphClass
    var racineMot: MotClass
    var prefixe: [String]
    var suffixe: [String]
    var partieDiscours: PartieDiscoursEnum
    var definition: [String]
    var motsApparantesFR: [MotClass]
    var motsApparantesWO: [String]

    var note: String

    var isLearned: Bool = false

    init(
        formeDico: String,
        racineMorph: RacineMorphClass,
        racineMot: MotClass,
        prefixe: [String],
        suffixe: [String],
        partieDiscours: PartieDiscoursEnum,
        definition: [String],
        motsApparantesFR: [MotClass],
        motsApparantesWO: [String],
        note: String,
        isLearned: Bool
    ) {
        self.formeDico = formeDico
        self.racineMorph = racineMorph
        self.racineMot = racineMot
        self.prefixe = prefixe
        self.suffixe = suffixe
        self.partieDiscours = partieDiscours
        self.definition = definition
        self.motsApparantesFR = motsApparantesFR
        self.motsApparantesWO = motsApparantesWO
        self.note = note
        self.isLearned = isLearned
    }
}

// MARK: - Protocols

protocol Pluriel: AnyObject {
    var formePlu: String { get set }
}

// MARK: - Classes filles

class NomClass: MotClass, Pluriel {
    var genre: GenreEnum
    var formePlu: String

    init(
        formeDico: String,
        racineMorph: RacineMorphClass,
        racineMot: MotClass,
        prefixe: [String],
        suffixe: [String],
        partieDiscours: PartieDiscoursEnum,
        definition: [String],
        motsApparantesFR: [MotClass],
        motsApparantesWO: [String],
        note: String,
        isLearned: Bool,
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
            motsApparantesWO: motsApparantesWO,
            note: note,
            isLearned: isLearned
        )
    }
}

class AdjectifClass: MotClass, Pluriel {
    var formePlu: String
    var formeFem: String
    var formeFemPlu: String

    init(
        formeDico: String,
        racineMorph: RacineMorphClass,
        racineMot: MotClass,
        prefixe: [String],
        suffixe: [String],
        partieDiscours: PartieDiscoursEnum,
        definition: [String],
        motsApparantesFR: [MotClass],
        motsApparantesWO: [String],
        note: String,
        isLearned: Bool,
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
            motsApparantesWO: motsApparantesWO,
            note: note,
            isLearned: isLearned
        )
    }
}

