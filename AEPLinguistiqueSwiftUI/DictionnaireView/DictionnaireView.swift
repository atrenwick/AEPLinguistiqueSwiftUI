//
//  DictionnaireView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 30/11/2026.
//

import SwiftUI

struct DictionnaireView: View {

    @State private var pickerValue: Int = 0
    @State private var isToggleSelected: Bool = false
    @State private var searchedString: String = ""

    var body: some View {
        NavigationStack {

            // TODO: Enlever Zstack + couleur après installation TabView
            ZStack {
                Color.fauxBlanc100.ignoresSafeArea()

                VStack {
                    DictionnairePickerView(
                        pickerValue: $pickerValue,
                        isToggleSelected: $isToggleSelected
                    )
                    .padding()
                    
                    ScrollView{
                        LazyVStack{
                            ForEach(SampleData.allMots) { mot in
                                DictionnaireMotCardView(mot: mot)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    
                    Spacer()

                }
                .navigationTitle("Recherche")
                .searchable(text: $searchedString)
            }
        }
    }
}

#Preview {
    TabView {
        Tab("Recherche", systemImage: "magnifyingglass") {
            NavigationStack {
                DictionnaireView()
            }
        }
    }
}
