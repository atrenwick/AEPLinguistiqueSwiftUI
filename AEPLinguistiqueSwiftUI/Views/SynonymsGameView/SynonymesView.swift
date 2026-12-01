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
    @State var showMe = true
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
            .sheet(isPresented: $showMe ){
                SynExplanationView(dataForRound: dataForRound)
                    .presentationDetents([.fraction(0.25)])
            }
        }.environment(sgvm)
        .onAppear {
            sgvm.runTimer()
        }
        
    }

}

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

struct SynExplanationView: View{
    let dataForRound: SynonymGameDataForOneRound
    var explanation: String {
        explainSynonyms(dataForRound: dataForRound)
    }
    var body: some View{
        
        Text ("Explanaiton : \(explanation)")
        
    }
    func explainSynonyms(dataForRound: SynonymGameDataForOneRound)-> String {
        let intrus = dataForRound.preparedSyns.filter {$0.isIntrus}
        let intrusGeneric = intrus[0].synPair.syn.rawValue
        
        let groupItems = dataForRound.preparedSyns.filter {!$0.isIntrus}
        let groupGeneric =  groupItems[0].synPair.syn.rawValue
        
        let outputText: String = "\(groupItems[0].word), \(groupItems[1].word) et \(groupItems[2].word) sont des \(groupGeneric) alors que \(intrus[0].word) est un \(intrusGeneric)"
        return outputText
    }

}

