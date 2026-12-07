//
//  MotDetailTitleView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import SwiftUI

struct MotDetailTitleView: View {

    let mot: MotClass

    let selectedSection: MotDetailSection

    var body: some View {

        HStack {
            if !mot.prefixes.isEmpty {
                ForEach(mot.prefixes) { pf in
                    Text(pf.core)
                        .font(selectedSection == .prefixes ? .headline : .body)
                        .fontWeight(selectedSection == .prefixes ? .heavy : .light)
                        .foregroundStyle(selectedSection == .prefixes ? .violet100 : .violet50)
                    Text(" + ")
                }
            }

            if let rootMot = mot.radical {
                Text(rootMot)
                    .font(selectedSection == .radical ? .headline : .body)
                    .fontWeight(selectedSection == .radical ? .heavy : .light)
                    .foregroundStyle(selectedSection == .radical ? .bleuIndigo100 : .bleuIndigo50)
            }

            if !mot.suffixes.isEmpty {
                ForEach(mot.suffixes) { af in
                    Text(" + ")
                    Text(af.core)
                        .font(selectedSection == .suffixes ? .headline : .body)
                        .fontWeight(selectedSection == .suffixes ? .heavy : .light)
                        .foregroundStyle(selectedSection == .suffixes ? .violet100 : .violet50)
                }
            }
        }
    }

}

#Preview {
    MotDetailTitleView(mot: SampleData.coloriage, selectedSection: .radical)
}
