//
//  DicoPickerView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//
// ROMAIN CONFRERE

import SwiftUI

struct DicoPickerView: View {

    @Binding var pickerValue: DictionnaireFilter
    @Binding var isToggleSelected: Bool

    var body: some View {

        VStack {
            HStack {
                Text("Mots / Racines")
                Spacer()
                Picker("", selection: $pickerValue) {
                    ForEach(DictionnaireFilter.allCases) { filter in
                        Text(filter.rawValue)
                    }
                }
            }

            // TODO: Check if usable
            //            Divider()
            //                Toggle(
            //                    "Afficher concepts proches",
            //                    isOn: $isToggleSelected
            //                )
            //                .tint(.jade100)

        }
        .padding()
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(
            color: .black.opacity(0.15),
            radius: 15,
            x: 5,
            y: 5
        )
    }
}

#Preview {
    DicoPickerView(
        pickerValue: .constant(.totalite),
        isToggleSelected: .constant(true)
    )
}
