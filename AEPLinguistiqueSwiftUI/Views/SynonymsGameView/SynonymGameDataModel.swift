
//  SynonymGameDataModel.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.


import Foundation
import SwiftData

@Model
final class PersistedSynonymPair{
    var form: String
    var targetRawValue: String
    
    init(form: String, targetRawValue: String){
        self.form = form
        self.targetRawValue = targetRawValue
    }
    var toStruct: SynonymPair {
        let target = SynonymTarget(rawValue: targetRawValue) ?? .house
        return SynonymPair(form: form, syn: target)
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
struct SynonymPair {
    let form: String
    let syn: SynonymTarget
    
    var asPersistentSP: PersistedSynonymPair{
        return PersistedSynonymPair(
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
}

let testDataArray = [
    SynonymPair(form: "Maison", syn: .house),
    SynonymPair(form: "Appartement", syn: .house),
    SynonymPair(form: "Hôtel", syn: .house),

    SynonymPair(form: "Képi", syn: .hat),
    SynonymPair(form: "Casquette", syn: .hat),
    SynonymPair(form: "Haut de forme", syn: .hat),

    SynonymPair(form: "Chaussure", syn: .shoe),
    SynonymPair(form: "Mule", syn: .shoe),
    SynonymPair(form: "Botte", syn: .shoe),

    SynonymPair(form: "Banane", syn: .fruit),
    SynonymPair(form: "Melon", syn: .fruit),
    SynonymPair(form: "Fraise", syn: .fruit),

    SynonymPair(form: "Alligator", syn: .crocodylidae),
    SynonymPair(form: "Caïman", syn: .crocodylidae),
    SynonymPair(form: "Crocodile", syn: .crocodylidae)
]
