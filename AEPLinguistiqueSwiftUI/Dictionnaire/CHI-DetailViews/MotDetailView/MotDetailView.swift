//
//  MotDetailView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//
// ROMAIN CONFRERE

import SwiftUI

struct MotDetailView: View {

    
    // MARK: - Properties + Init
    
    @Environment(UserProfile.self) private var userProfile
    @State private var mdvm: MotDetailViewModel
    
    init(mot: MotClass) {
        _mdvm = State(initialValue: MotDetailViewModel(mot: mot))
    }

    // MARK: - Body
    
    var body: some View {

        ScrollView {

            VStack(spacing: 40) {

                morphologieSection
                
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

                if userProfile.isStudying(mdvm.mot) {
                    Button(role: .destructive) {
                        withAnimation {
                            userProfile.toggleStudying(mdvm.mot)
                        }
                    } label: {
                        Label("Retirer de ma liste", systemImage: "checkmark.circle.fill")
                    }
                    .buttonStyle(.bordered)
                } else {
                    Button {
                        withAnimation {
                            userProfile.toggleStudying(mdvm.mot)
                        }
                    } label: {
                        Label("Apprendre ce mot", systemImage: "plus.circle")
                    }
                    .buttonStyle(.borderedProminent)
                }

            }
            .padding(.horizontal)
            

        }
        .safeAreaPadding(.bottom, 24)
        .navigationTitle(mdvm.mot.formeDico)
        .toolbarTitleDisplayMode(.large)
    }
    
    
    // MARK: - Subviews
    
    private var morphologieSection: some View {
        
        VStack {
    
            MotDetailTitleView(
                mot: mdvm.mot,
                selectedSection: mdvm.selectedSection
            )
            .padding(.vertical)

            Picker("", selection: $mdvm.selectedSection) {
                ForEach(mdvm.availableSections) { section in
                    Text(section.rawValue.capitalized)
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
                    downArrow
                    MotParentDGView(
                        mot: par,
                        partieDiscours: mdvm.formatPartieDiscours(
                            for: par
                        )
                    )

                }

                if let racine = mdvm.mot.racineMorph {
                    downArrow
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
    }
    
    private var downArrow: some View {
        Image(systemName: "guidepoint.vertical")
            .foregroundStyle(.gray.opacity(0.4))
            .padding(.vertical, 10)
    }
}

#Preview {
    NavigationStack {
        MotDetailView(mot: SampleData.mecontentement)
            .environment(UserProfile())
            .background(.fauxBlanc100)
    }
}
