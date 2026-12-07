//
//  MotDetailAppFRView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 03/12/2026.
//
// ROMAIN CONFRERE


import SwiftUI

struct MotsApparentesDGView: View {

    let mot: MotClass

    @State private var isDGExpanded: Bool = false

    var body: some View {

        DisclosureGroup(isExpanded: $isDGExpanded) {
            Divider().hidden()
            if !mot.motsApparentesFR.isEmpty {
                HStack {
                    Text("Mots français")
                    Spacer()
                }
                LazyVGrid(
                    columns: [GridItem(.flexible()), GridItem(.flexible())],
                    alignment: .leading
                ) {
                    ForEach(mot.motsApparentesFR) { motApp in
                        Text("- " + motApp.formeDico)
                    }
                }
            }
            
            if !mot.motsApparentesFR.isEmpty && !mot.motsApparentesWO.isEmpty {
                Divider()
                    .padding(5)
            }

            if !mot.motsApparentesWO.isEmpty {
                HStack {
                    Text("Mots étrangers")
                    Spacer()
                }
                LazyVGrid(columns: [
                    GridItem(.flexible()), GridItem(.flexible()),
                ], alignment: .leading) {
                    ForEach(mot.motsApparentesWO, id: \.self) { motApp in
                        Text("- " + motApp)
                    }
                }
            }
            
            if mot.motsApparentesFR.isEmpty && mot.motsApparentesWO.isEmpty {
                Text("Aucun mot apparenté n'a été trouvé.")
            }
            
        } label: {
            Text("Mots apparentés")
                .bold()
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
    MotsApparentesDGView(mot: SampleData.coloriage)
}
