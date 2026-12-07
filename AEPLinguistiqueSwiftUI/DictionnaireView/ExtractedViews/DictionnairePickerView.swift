//
//  DictionnairePickerView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//

import SwiftUI

struct DictionnairePickerView: View {

    @Binding var pickerValue: DictionnaireFilter
    @Binding var isToggleSelected: Bool

    var body: some View {

        VStack {
            HStack {
                Text("Mots / Racines")
                Spacer()
                Picker("", selection: $pickerValue) {
                    ForEach(DictionnaireFilter.allCases){filter in
                        Text(filter.rawValue)
                    }
                }
            }

            Divider()

            HStack {
                Toggle(
                    "Afficher concepts proches",
                    isOn: $isToggleSelected
                )
                .tint(.jade100)
            }

        }
        .padding()
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(
            color: .black.opacity(0.15),
            radius: CGFloat(15),
            x: CGFloat(5),
            y: CGFloat(5)
        )
    }
}

#Preview {
    DictionnairePickerView(
        pickerValue: .constant(.totalite),
        isToggleSelected: .constant(true)
    )
}
