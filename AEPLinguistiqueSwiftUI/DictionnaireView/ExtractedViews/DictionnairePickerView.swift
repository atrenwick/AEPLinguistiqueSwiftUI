//
//  DictionnairePickerView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//

import SwiftUI

struct DictionnairePickerView: View {

    @Binding var pickerValue: Int
    @Binding var isToggleSelected: Bool

    var body: some View {

        VStack {
            HStack {
                Text("Mots / racineMorphs")
                Spacer()
                Picker("", selection: $pickerValue) {
                    Text("Totalité").tag(0)
                    Text("Mots").tag(1)
                    Text("racineMorphs").tag(2)
                }
                .tint(.jade100)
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
        pickerValue: .constant(0),
        isToggleSelected: .constant(true)
    )
}
