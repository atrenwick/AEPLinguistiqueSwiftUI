
//  IntrusGameDataModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.


import Foundation
import SwiftData

//MARK: data model for SwiftData
@Model
final class PersistedIntrusPair{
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
    // safely convert PersistedIntrusPair to IntrusPair for game
    var toStruct: IntrusPair {
        let synTarget = SynonymTarget(rawValue: targetRawValue) ?? .house
        let posOut = PartieDiscoursEnum(rawValue: pos) ?? .nom
        let level = SynonymLevel(rawValue: level) ?? .easy
        return IntrusPair(pos: posOut, level: level, form: form, syn: synTarget)
    }
}
// MARK: Enumerations pour le jeu de synonymes + ses données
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

enum DataSource: String, Identifiable, CaseIterable {
    var id: Self { self }
    case manual // data loaded from testDataVersion2 ci-dessous, used in Canvas, simulator ??
    case auto  // data loaded from SwiftData, for use on iPhone…
}

/// structure qui contient les synonymes + l'intrus, mélangés,  + l'ID de l'intrus
struct IntrusGameDataForOneRound {
    let preparedSyns: [PreparedSynonym]
    let intrusID: UUID
}

/// struct de base p
struct PreparedSynonym:  Identifiable {
    let id = UUID()
    let word: String
    let isIntrus: Bool
    let synPair: IntrusPair
}

struct IntrusPair {
    let pos: PartieDiscoursEnum
    let level: SynonymLevel
    let form: String
    let syn: SynonymTarget
    
    var asPersistentSP: PersistedIntrusPair{
        return PersistedIntrusPair(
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

let testDataVersion2 = [
    IntrusPair(pos:.nom, level: .easy, form: "Maison", syn: .house),
    IntrusPair(pos:.nom, level: .easy, form: "Appartement", syn: .house),
    IntrusPair(pos:.nom, level: .easy, form: "Hôtel", syn: .house),
    IntrusPair(pos:.nom, level: .easy, form: "Képi", syn: .hat),
    IntrusPair(pos:.nom, level: .easy, form: "Casquette", syn: .hat),
    IntrusPair(pos:.nom, level: .easy, form: "Haut de forme", syn: .hat),
    IntrusPair(pos:.nom, level: .easy, form: "Chaussure", syn: .shoe),
    IntrusPair(pos:.nom, level: .easy, form: "Mule", syn: .shoe),
    IntrusPair(pos:.nom, level: .easy, form: "Botte", syn: .shoe),
    IntrusPair(pos:.nom, level: .easy, form: "Banane", syn: .fruit),
    IntrusPair(pos:.nom, level: .easy, form: "Melon", syn: .fruit),
    IntrusPair(pos:.nom, level: .easy, form: "Fraise", syn: .fruit),
    IntrusPair(pos:.nom, level: .easy, form: "Alligator", syn: .crocodylidae),
    IntrusPair(pos:.nom, level: .easy, form: "Caïman", syn: .crocodylidae),
    IntrusPair(pos:.nom, level: .easy, form: "Crocodile", syn: .crocodylidae),
    IntrusPair(pos:.adverbe, level: .hard, form: "Subrepticement", syn: .discretely),
    IntrusPair(pos:.adverbe, level: .hard, form: "En douce", syn: .discretely),
    IntrusPair(pos:.adverbe, level: .hard, form: "En catimini", syn: .discretely),

    IntrusPair(pos:.adverbe, level: .hard, form: "Abscons", syn: .incomprehensible),
    IntrusPair(pos:.adverbe, level: .hard, form: "Tarabiscoté", syn: .incomprehensible),
    IntrusPair(pos:.adverbe, level: .hard, form: "Amphigourique", syn: .incomprehensible),

    IntrusPair(pos:.adverbe, level: .hard, form: "Inexorablement", syn: .inexorably),
    IntrusPair(pos:.adverbe, level: .hard, form: "Implacablement", syn: .inexorably),
    IntrusPair(pos:.adverbe, level: .hard, form: "Indéfectiblement", syn: .inexorably),

    IntrusPair(pos:.adverbe, level: .hard, form: "Paradoxalement", syn: .paradoxically),
    IntrusPair(pos:.adverbe, level: .hard, form: "Antinomiquement", syn: .paradoxically),
    IntrusPair(pos:.adverbe, level: .hard, form: "Contradictoirement", syn: .paradoxically),

    IntrusPair(pos:.adverbe, level: .hard, form: "Tacitement", syn: .implicitly),
    IntrusPair(pos:.adverbe, level: .hard, form: "Implicitement", syn: .implicitly),
    IntrusPair(pos:.adverbe, level: .hard, form: "Sous-jacemment", syn: .implicitly),

    IntrusPair(pos:.adjectif, level: .hard, form: "Évanescent", syn: .ephemeral),
    IntrusPair(pos:.adjectif, level: .hard, form: "Fugace", syn: .ephemeral),
    IntrusPair(pos:.adjectif, level: .hard, form: "Éthéré", syn: .ephemeral),

    IntrusPair(pos:.adjectif, level: .hard, form: "Récondite", syn: .esoteric),
    IntrusPair(pos:.adjectif, level: .hard, form: "Abstruse", syn: .esoteric),
    IntrusPair(pos:.adjectif, level: .hard, form: "Ésotérique", syn: .esoteric),

    IntrusPair(pos:.adjectif, level: .hard, form: "Récalcitrant", syn: .obstinate),
    IntrusPair(pos:.adjectif, level: .hard, form: "Réfractaire", syn: .obstinate),
    IntrusPair(pos:.adjectif, level: .hard, form: "Obstiné", syn: .obstinate)
]
