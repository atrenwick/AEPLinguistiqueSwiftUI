//
//  MotDetailTitleView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//
// ROMAIN CONFRERE

import SwiftUI

struct MotDetailTitleView: View {

    let mot: MotClass
    let selectedSection: MotDetailSection

    
    // MARK: - Body
    
    var body: some View {

        HStack {
            ForEach(mot.prefixes) { pf in
                morphemeText(
                    pf.core,
                    for: .prefixes,
                    activeColor: .violet100,
                    inactiveColor: .violet50
                )
                Text(" + ")
            }

            if let rootMot = mot.radical {
                morphemeText(
                    rootMot,
                    for: .radical,
                    activeColor: .bleuIndigo100,
                    inactiveColor: .bleuIndigo50
                )
            }

            ForEach(mot.suffixes) { sf in
                Text(" + ")
                morphemeText(
                    sf.core,
                    for: .suffixes,
                    activeColor: .violet100,
                    inactiveColor: .violet50
                )
            }
        }
    }

    // MARK: - Subviews

    private func morphemeText(
        _ text: String,
        for section: MotDetailSection,
        activeColor: Color,
        inactiveColor: Color
    ) -> some View {
        let isSelected = selectedSection == section
        return Text(text)
            .font(isSelected ? .headline : .body)
            .fontWeight(isSelected ? .heavy : .light)
            .foregroundStyle(isSelected ? activeColor : inactiveColor)
    }
}

#Preview {
    MotDetailTitleView(mot: SampleData.coloriage, selectedSection: .radical)
}
