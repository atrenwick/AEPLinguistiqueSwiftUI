//
//  MotDetailAppFRView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 03/12/2026.
//

import SwiftUI

struct MotsApparentesDGView: View {

    let mot: MotClass

    @State var isDGExpanded: Bool = false

    var body: some View {

        DisclosureGroup(isExpanded: $isDGExpanded) {
            Divider().hidden()
            if !mot.motsApparantesFR.isEmpty {
                HStack {
                    Text("Mots français")
                    Spacer()
                }
                LazyVGrid(
                    columns: [GridItem(.flexible()), GridItem(.flexible())],
                    alignment: .leading
                ) {
                    ForEach(mot.motsApparantesFR) { motApp in
                        Text("- " + motApp.formeDico)
                    }
                }
            }
            
            if !mot.motsApparantesFR.isEmpty && !mot.motsApparantesWO.isEmpty {
                Divider()
                    .padding(5)
            }

            if !mot.motsApparantesWO.isEmpty {
                HStack {
                    Text("Mots étrangers")
                    Spacer()
                }
                LazyVGrid(columns: [
                    GridItem(.flexible()), GridItem(.flexible()),
                ], alignment: .leading) {
                    ForEach(mot.motsApparantesWO, id: \.self) { motApp in
                        Text("- " + motApp)
                    }
                }
            }
            
            if mot.motsApparantesFR.isEmpty && mot.motsApparantesWO.isEmpty {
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
