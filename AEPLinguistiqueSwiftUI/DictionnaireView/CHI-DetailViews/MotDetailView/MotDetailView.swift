//
//  MotDetailView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 02/12/2026.
//

import SwiftUI

// FIXME: Wrong place, need to put elsewhere
func getArrayOfParents(mot: MotClass) -> [MotClass] {
    var parents: [MotClass] = []
    var current = mot.racineMot
    
    while let parent = current {
        parents.append(parent)
        current = parent.racineMot
    }
    
    return parents
}

struct MotDetailView: View {
    
    let mot: MotClass
    
    @State private var pickerValue: Int = 1
    @State private var selectedExemple: String? = nil
    
    var body: some View {
        
        ScrollView{
            
            VStack(spacing: 40){
                
                // TODO: Add color + bold() link to picker ?
                MotDetailTitleView(mot: mot)
                
                
                // TODO: Finish adaptive picker (make 4 extracted views ?)
                
                Picker("", selection: $pickerValue) {
                    if !mot.prefixes.isEmpty {
                        Image(systemName: "arrow.backward.to.line").tag(0)
                    }
                    Image(systemName: "target").tag(1)
                    if !mot.suffixes.isEmpty{
                        Image(systemName: "arrow.forward.to.line").tag(2)
                    }
                }.pickerStyle(.segmented)
                
                /* TODO:
                 - Root chain
                 - Clean the !
                 */
                
                
                
                switch pickerValue {
                case 1:
                    VStack{
                        ForEach(getArrayOfParents(mot: mot)){par in
                            Image(systemName: "arrow.down")
                                .padding(.vertical, 10)
                            MotParentDGView(mot: par)
                            
                        }
                        
                        Image(systemName: "arrow.down")
                            .padding(.vertical, 10)
                        
                        RacineParentDGView(racine: mot.racineMorph!)
                        
                    }
                    
                    
                default:
                    Text("baba")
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
            .onAppear{selectedExemple = mot.exemples.randomElement()}
        }
    }
}

#Preview {
    MotDetailView(mot: SampleData.coloriage)
        .background(.fauxBlanc100)
}
