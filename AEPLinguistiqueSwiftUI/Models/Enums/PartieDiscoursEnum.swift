//
//  PartieDiscoursEnum.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//

import Foundation

enum PartieDiscoursEnum: String, CaseIterable {
    case nom, verbe, adjectif, adverbe
    case determinant = "déterminant"
    case pronom, coordonnant,
        subordonnant
}
