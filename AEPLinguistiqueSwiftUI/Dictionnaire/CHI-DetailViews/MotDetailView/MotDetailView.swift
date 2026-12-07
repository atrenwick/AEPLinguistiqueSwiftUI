//
//  MotDetailView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import SwiftUI

struct MotDetailView: View {

    @State private var mdvm: MotDetailViewModel

    init(mot: MotClass) {
        _mdvm = State(initialValue: MotDetailViewModel(mot: mot))
    }

    var body: some View {

        ScrollView {

            VStack(spacing: 40) {

                VStack {
                    MotDetailTitleView(
                        mot: mdvm.mot,
                        selectedSection: mdvm.selectedSection
                    )

                    Picker("", selection: $mdvm.selectedSection) {
                        ForEach(mdvm.availableSections) { section in
                            Image(systemName: section.rawValue)
                        }
                    }.pickerStyle(.segmented)

                    switch mdvm.selectedSection {
                    case .prefixes:
                        ForEach(mdvm.mot.prefixes) { pf in
                            AffixeDGView(
                                affixe: pf,
                                formattedCore: mdvm.formatAffixe(pf)
                            )
                        }

                    case .radical:
                        ForEach(mdvm.parents) { par in
                            Image(systemName: "arrow.down")
                                .foregroundStyle(.gray.opacity(0.7))
                                .padding(.vertical, 10)
                            MotParentDGView(
                                mot: par,
                                partieDiscours: mdvm.formatPartieDiscours(
                                    for: mdvm.mot
                                )
                            )

                        }

                        if let racine = mdvm.mot.racineMorph {
                            Image(systemName: "arrow.down")
                                .foregroundStyle(.gray.opacity(0.7))
                                .padding(.vertical, 10)
                            RacineParentView(racine: racine)
                        }

                    case .suffixes:
                        ForEach(mdvm.mot.suffixes) { sf in
                            AffixeDGView(
                                affixe: sf,
                                formattedCore: mdvm.formatAffixe(sf)
                            )
                        }
                    }
                }
                if let exemple = mdvm.selectedExemple {
                    Text("« " + exemple + " »")
                        .foregroundStyle(.gray)
                        .italic()
                }

                MotsApparentesDGView(mot: mdvm.mot)

                DefinitionDGView(
                    mot: mdvm.mot,
                    partieDiscours: mdvm.formatPartieDiscours(for: mdvm.mot)
                )

                Button {
                    // TODO: Button action
                } label: {
                    Text("Apprendre ce mot")
                }
                .buttonStyle(.borderedProminent)

                Spacer()

            }
            .padding(.horizontal)
            

        }
        .navigationTitle(mdvm.mot.formeDico)
        .toolbarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        MotDetailView(mot: SampleData.mecontentement)
            .background(.fauxBlanc100)
    }
}
