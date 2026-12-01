//
//  SynonymesView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI

struct SynonymesView: View {
/*
 load from environment cf state when integrated into tab bar
 @Environment(SynonymGameViewModel.self) internal var model
*/
    @State var sgvm: SynonymGameViewModel = SynonymGameViewModel()
    @State var dataForRound: SynonymGameDataForOneRound

    var body: some View {
        
        NavigationStack{
            VStack{
                SynonymsInfoBarView()
                ForEach(dataForRound.preparedSyns){prepSyn in
                    SynGameMainButtonView(prepSyn: prepSyn)
                }
            }
            .navigationTitle("Chercher l'intrus")
            .navigationBarTitleDisplayMode(.inline)
            
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button {
                        print("Hello")
                        let newData = SynonymGameViewModel.prepareOneSynGameRound()
                        guard !newData.isEmpty else { return }
                        dataForRound = newData[0]
                        sgvm.showIncorrectChoice = false
                        sgvm.showCorrectLabel = false
                        sgvm.runTimer()
                        
                    } label: {
                        Text("Next")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                    
                }
            }
        }.environment(sgvm)
        .onAppear {
            sgvm.runTimer()
        }
        
    }
}

#Preview {

    let synList: [String] = ["Képi", "Casquette", "Haut de forme"]
    let intrus: String = "Chaussure"
    let dataForRound = SynonymGameViewModel.prepareSynonyms(synList: synList, intrus: intrus)
    SynonymesView(dataForRound: dataForRound)
}
