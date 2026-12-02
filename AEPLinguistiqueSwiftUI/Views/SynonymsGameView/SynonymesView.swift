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
//    @State var showMe = true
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
                        let newData = SynonymGameViewModel.prepareOneSynGameRound()
                        guard !newData.isEmpty else { return }
                        dataForRound = newData[0]
                        sgvm.showIncorrectChoice = false
                        sgvm.showCorrectLabel = false
                        sgvm.showExplanation = false
                        sgvm.showCorrectOverlay = false
                        sgvm.showIncorrectOverlay = false
                        sgvm.runTimer()
                        
                    } label: {
                        Text("Next")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                }
            }
            .sheet(isPresented: $sgvm.showExplanation ){
                SynExplanationView(dataForRound: dataForRound)
                    .presentationDetents([.fraction(0.25)])
            }
        }.environment(sgvm)
        .onAppear {
            sgvm.runTimer()
        }
    }
}
// need func - on timeout -> display change, show explanation

#Preview {
    let synList: [SynonymPair] = [
        SynonymPair(form: "Képi", syn: .hat),
        SynonymPair(form: "Casquette", syn: .hat),
        SynonymPair(form: "Haut de forme", syn: .hat)
    ]
    let intrus: SynonymPair = SynonymPair(form: "Botte", syn: .shoe)

    let dataForRound = SynonymGameViewModel.prepareSynonyms(synList: synList, intrus: intrus)
    SynonymesView(dataForRound: dataForRound)
}



//"^[\(items.count) \category.id)](inflect: true)"


