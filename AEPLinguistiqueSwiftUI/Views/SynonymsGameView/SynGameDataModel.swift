
//  SynGameDataModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.


import Foundation
import SwiftData

@Model
final class PersistedSynonymPair{
    var level: String
    var pos: String
    var form: String
    var targetRawValue: String
    
    init(
        level: String,
        pos: String,
        form: String,
        targetRawValue: String
        
    ){
        self.level = level
        self.pos = pos
        self.form = form
        self.targetRawValue = targetRawValue
    }
    var toStruct: SynonymPair {
        let synTarget = SynonymTarget(rawValue: targetRawValue) ?? .house
        let posOut = PartieDiscoursEnum(rawValue: pos) ?? .nom
        let level = SynonymLevel(rawValue: level) ?? .easy
        return SynonymPair(pos: posOut, level: level, form: form, syn: synTarget)
    }
}


/// structure qui contient les synonymes + l'intrus, mélangés,  + l'ID de l'intrus
struct SynonymGameDataForOneRound {
    let preparedSyns: [PreparedSynonym]
    let intrusID: UUID
}

/// struct simple qui contient la forme écrite + la mention qu'il est i'intrus ou non
struct PreparedSynonym:  Identifiable {
    let id = UUID()
    let word: String
    let isIntrus: Bool
    let synPair: SynonymPair
}

enum SynonymLevel: String, Identifiable, CaseIterable{
    var id: Self {self}
    case easy
    case hard
    
    var displayName: String {
        switch self {
        case .easy:
            "Facile"
        case .hard:
            "Difficile"
        }
    }
}

struct SynonymPair {
    let pos: PartieDiscoursEnum
    let level: SynonymLevel
    let form: String
    let syn: SynonymTarget
    
    var asPersistentSP: PersistedSynonymPair{
        return PersistedSynonymPair(
            level: level.rawValue,
            pos: pos.rawValue,
            form: form,
            targetRawValue: syn.rawValue
        )
    }
}
enum SynonymTarget: String, Identifiable, CaseIterable {
    var id: Self { self }
    case house = "Maison"
    case hat = "Chapeau"
    case shoe = "Chaussure"
    case fruit = "Fruit"
    case crocodylidae = "Crocodylidae"
    case discretely = "Secrètement"
    case incomprehensible = "Incompréhensible"
    case inexorably = "Inexorablement"
    case paradoxically = "Paradoxalement"
    case implicitly = "Implicitement"
        
        // New Advanced Adjectives
    case ephemeral = "Évanescent"
    case esoteric = "Récondite"
    case obstinate = "Récalcitrant"
    
    var level: SynonymLevel {
        switch self {
        case .house, .hat, .shoe, .fruit, .crocodylidae : return .easy
        default: return .hard
        
        }
    }
    
}

//let testDataArray = [
//    SynonymPair(pos: .nom, level: .easy, form: "Maison", syn: .house),
//    SynonymPair(pos: .nom, level: .easy, form: "Appartement", syn: .house),
//    SynonymPair(pos: .nom, level: .easy, form: "Hôtel", syn: .house),
//
//    SynonymPair(pos: .nom, level: .easy, form: "Képi", syn: .hat),
//    SynonymPair(pos: .nom, level: .easy, form: "Casquette", syn: .hat),
//    SynonymPair(pos: .nom, level: .easy, form: "Haut de forme", syn: .hat),
//
//    SynonymPair(pos: .nom, level: .easy, form: "Chaussure", syn: .shoe),
//    SynonymPair(pos: .nom, level: .easy, form: "Mule", syn: .shoe),
//    SynonymPair(pos: .nom, level: .easy, form: "Botte", syn: .shoe),
//
//    SynonymPair(pos: .nom, level: .easy, form: "Banane", syn: .fruit),
//    SynonymPair(pos: .nom, level: .easy, form: "Melon", syn: .fruit),
//    SynonymPair(pos: .nom, level: .easy, form: "Fraise", syn: .fruit),
//
//    SynonymPair(pos: .nom, level: .easy, form: "Alligator", syn: .crocodylidae),
//    SynonymPair(pos: .nom, level: .easy, form: "Caïman", syn: .crocodylidae),
//    SynonymPair(pos: .nom, level: .easy, form: "Crocodile", syn: .crocodylidae)
//]


let testDataVersion2 = [
    SynonymPair(pos:.nom, level: .easy, form: "Maison", syn: .house),
    SynonymPair(pos:.nom, level: .easy, form: "Appartement", syn: .house),
    SynonymPair(pos:.nom, level: .easy, form: "Hôtel", syn: .house),
    SynonymPair(pos:.nom, level: .easy, form: "Képi", syn: .hat),
    SynonymPair(pos:.nom, level: .easy, form: "Casquette", syn: .hat),
    SynonymPair(pos:.nom, level: .easy, form: "Haut de forme", syn: .hat),
    SynonymPair(pos:.nom, level: .easy, form: "Chaussure", syn: .shoe),
    SynonymPair(pos:.nom, level: .easy, form: "Mule", syn: .shoe),
    SynonymPair(pos:.nom, level: .easy, form: "Botte", syn: .shoe),
    SynonymPair(pos:.nom, level: .easy, form: "Banane", syn: .fruit),
    SynonymPair(pos:.nom, level: .easy, form: "Melon", syn: .fruit),
    SynonymPair(pos:.nom, level: .easy, form: "Fraise", syn: .fruit),
    SynonymPair(pos:.nom, level: .easy, form: "Alligator", syn: .crocodylidae),
    SynonymPair(pos:.nom, level: .easy, form: "Caïman", syn: .crocodylidae),
    SynonymPair(pos:.nom, level: .easy, form: "Crocodile", syn: .crocodylidae),
    SynonymPair(pos:.adverbe, level: .hard, form: "Subrepticement", syn: .discretely),
    SynonymPair(pos:.adverbe, level: .hard, form: "En douce", syn: .discretely),
    SynonymPair(pos:.adverbe, level: .hard, form: "En catimini", syn: .discretely),

    SynonymPair(pos:.adverbe, level: .hard, form: "Abscons", syn: .incomprehensible),
    SynonymPair(pos:.adverbe, level: .hard, form: "Tarabiscoté", syn: .incomprehensible),
    SynonymPair(pos:.adverbe, level: .hard, form: "Amphigourique", syn: .incomprehensible),

    SynonymPair(pos:.adverbe, level: .hard, form: "Inexorablement", syn: .inexorably),
    SynonymPair(pos:.adverbe, level: .hard, form: "Implacablement", syn: .inexorably),
    SynonymPair(pos:.adverbe, level: .hard, form: "Indéfectiblement", syn: .inexorably),

    SynonymPair(pos:.adverbe, level: .hard, form: "Paradoxalement", syn: .paradoxically),
    SynonymPair(pos:.adverbe, level: .hard, form: "Antinomiquement", syn: .paradoxically),
    SynonymPair(pos:.adverbe, level: .hard, form: "Contradictoirement", syn: .paradoxically),

    SynonymPair(pos:.adverbe, level: .hard, form: "Tacitement", syn: .implicitly),
    SynonymPair(pos:.adverbe, level: .hard, form: "Implicitement", syn: .implicitly),
    SynonymPair(pos:.adverbe, level: .hard, form: "Sous-jacemment", syn: .implicitly),

    SynonymPair(pos:.adjectif, level: .hard, form: "Évanescent", syn: .ephemeral),
    SynonymPair(pos:.adjectif, level: .hard, form: "Fugace", syn: .ephemeral),
    SynonymPair(pos:.adjectif, level: .hard, form: "Éthéré", syn: .ephemeral),

    SynonymPair(pos:.adjectif, level: .hard, form: "Récondite", syn: .esoteric),
    SynonymPair(pos:.adjectif, level: .hard, form: "Abstruse", syn: .esoteric),
    SynonymPair(pos:.adjectif, level: .hard, form: "Ésotérique", syn: .esoteric),

    SynonymPair(pos:.adjectif, level: .hard, form: "Récalcitrant", syn: .obstinate),
    SynonymPair(pos:.adjectif, level: .hard, form: "Réfractaire", syn: .obstinate),
    SynonymPair(pos:.adjectif, level: .hard, form: "Obstiné", syn: .obstinate)
]
