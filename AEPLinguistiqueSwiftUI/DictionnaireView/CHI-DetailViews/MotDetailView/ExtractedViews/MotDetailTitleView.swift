//
//  MotDetailTitleView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import SwiftUI

struct MotDetailTitleView: View {

    let mot: MotClass

    let pickerValue: Int

    var body: some View {

        HStack {
            if !mot.prefixes.isEmpty {
                ForEach(mot.prefixes) { pf in
                    Text(pf.core)
                        .font(pickerValue == 0 ? .headline : .body)
                        .fontWeight(pickerValue == 0 ? .heavy : .light)
                        .foregroundStyle(pickerValue == 0 ? .violet100 : .violet50)
                    Text(" + ")
                }
            }

            if let rootMot = mot.radical {
                Text(rootMot)
                    .font(pickerValue == 1 ? .headline : .body)
                    .fontWeight(pickerValue == 1 ? .heavy : .light)
                    .foregroundStyle(pickerValue == 1 ? .bleuIndigo100 : .bleuIndigo50)
            }

            if !mot.suffixes.isEmpty {
                ForEach(mot.suffixes) { af in
                    Text(" + ")
                    Text(af.core)
                        .font(pickerValue == 2 ? .headline : .body)
                        .fontWeight(pickerValue == 2 ? .heavy : .light)
                        .foregroundStyle(pickerValue == 2 ? .violet100 : .violet50)
                }
            }
        }
    }

}

#Preview {
    MotDetailTitleView(mot: SampleData.coloriage, pickerValue: 1)
}
