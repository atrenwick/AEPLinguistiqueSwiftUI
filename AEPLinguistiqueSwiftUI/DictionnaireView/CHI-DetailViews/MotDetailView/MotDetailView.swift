//
//  MotDetailView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import SwiftUI

struct MotDetailView: View {
    
    @State private var mdvm = MotDetailViewModel()
    
    let mot: MotClass
    
    @State private var pickerValue: Int = 1
    @State private var selectedExemple: String? = nil
    
    var body: some View {
        
        NavigationStack{
            
            ScrollView {
                
                VStack(spacing: 40) {
                    
                    VStack {
                        MotDetailTitleView(mot: mot, pickerValue: pickerValue)
                        
                        Picker("", selection: $pickerValue) {
                            if !mot.prefixes.isEmpty {
                                Image(systemName: "arrow.backward.to.line").tag(0)
                            }
                            Image(systemName: "target").tag(1)
                            if !mot.suffixes.isEmpty {
                                Image(systemName: "arrow.forward.to.line").tag(2)
                            }
                        }.pickerStyle(.segmented)
                        
                        switch pickerValue {
                        case 0:
                            ForEach(mot.prefixes) { pf in
                                Text(pf.core)
                                ForEach(pf.sens, id: \.self) { pfs in
                                    Text(pfs)
                                }
                            }
                            
                        case 1:
                            ForEach(mdvm.getArrayOfParents(mot: mot)) { par in
                                Image(systemName: "arrow.down")
                                    .padding(.vertical, 10)
                                MotParentDGView(mot: par)
                                
                            }
                            
                            Image(systemName: "arrow.down")
                                .padding(.vertical, 10)
                            
                            RacineParentDGView(racine: mot.racineMorph!)
                            
                        case 2:
                            ForEach(mot.suffixes) { sf in
                                Text(sf.core)
                                ForEach(sf.sens, id: \.self) { sfs in
                                    Text(sfs)
                                }
                            }
                            
                        default:
                            Text("baba")
                        }
                        
                    }
                    
                    if let exemple = selectedExemple {
                        Text("« " + exemple + " »")
                            .foregroundStyle(.gray)
                            .italic()
                    }
                    
                    MotsApparentesDGView(mot: mot)
                    
                    DefinitionDGView(mot: mot)
                    
                    Button {
                        // TODO: Button action
                    } label: {
                        Text("Apprendre ce mot")
                    }
                    .buttonStyle(.borderedProminent)
                    
                    Spacer()
                    
                }
                .padding(.horizontal)
                .navigationTitle(mot.formeDico)
                .toolbarTitleDisplayMode(.inline)
                .onAppear { selectedExemple = mot.exemples.randomElement() }
            }
        }
    }
}

#Preview {
    MotDetailView(mot: SampleData.mecontentement)
        .background(.fauxBlanc100)
}
