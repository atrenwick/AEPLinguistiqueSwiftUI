//
//  DicoUnavailableView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//
// ROMAIN CONFRERE

import SwiftUI

// MARK: - Display Model

enum ContentUnavailableDisplay {
    case noSearch, noMatch

    var title: String {
        switch self {
        case .noSearch:
            return "Rechercher dans le dictionnaire"

        case .noMatch:
            return "Aucun résultat"
        }
    }

    var logo: String {
        switch self {
        case .noSearch:
            return "magnifyingglass"

        case .noMatch:
            return "text.magnifyingglass"
        }
    }

    var text: String {
        switch self {
        case .noSearch:
            return
                "Saisissez un mot ou une racine dans la barre ci-dessus pour lancer la recherche."

        case .noMatch:
            return "Désolé, aucun mot ne semble correspondre à votre recherche."
        }
    }
}

// MARK: - View

struct DicoUnavailableView: View {

    let searchState: ContentUnavailableDisplay

    var body: some View {
        ContentUnavailableView(
            searchState.title,
            systemImage: searchState.logo,
            description: Text(searchState.text)
        )
    }
}

#Preview {
    DicoUnavailableView(searchState: .noSearch)
}
