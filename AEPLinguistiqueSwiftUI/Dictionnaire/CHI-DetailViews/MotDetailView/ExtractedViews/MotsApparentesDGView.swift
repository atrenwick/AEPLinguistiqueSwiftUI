//
//  MotsApparentesDGView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 03/12/2026.
//
// ROMAIN CONFRERE


import SwiftUI

struct MotsApparentesDGView: View {

    let mot: MotClass
    @State private var isDGExpanded: Bool = false

    
    // MARK: - Body
    
    var body: some View {

        DisclosureGroup(isExpanded: $isDGExpanded) {
            
            Divider().hidden()
            
            if !mot.motsApparentesFR.isEmpty {
                frenchWordsSection
            }
            
            if !mot.motsApparentesFR.isEmpty && !mot.motsApparentesWO.isEmpty {
                Divider()
                    .padding(5)
            }

            if !mot.motsApparentesWO.isEmpty {
                foreignWordsSection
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
            radius: 15,
            x: 5,
            y: 5
        )

    }
    
    // MARK: - Subviews

    private var frenchWordsSection: some View {
        VStack(alignment: .leading) {
            Text("Mots français")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], alignment: .leading) {
                ForEach(mot.motsApparentesFR) { motApp in
                    Text("• " + motApp.formeDico.capitalized)
                        .font(.body)
                }
            }
        }
    }
    
    private var foreignWordsSection: some View {
        VStack(alignment: .leading) {
            Text("Mots étrangers")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], alignment: .leading) {
                ForEach(mot.motsApparentesWO, id:\.self) { motApp in
                    Text("• " + motApp)
                        .font(.body)
                }
            }
        }
    }
}

#Preview {
    MotsApparentesDGView(mot: SampleData.coloriage)
}
