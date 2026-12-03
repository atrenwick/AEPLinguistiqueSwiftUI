//
//  SynonymesView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

//TODO : 1 opacity/color on expiry
//TODO : show explanation on expiry
//TODO : allow only 1 update of score per round

import SwiftUI
import SwiftData
struct SynonymesView: View {
/*
 load from environment cf state when integrated into tab bar
 @Environment(SynonymGameViewModel.self) internal var model
*/
    @Environment(\.modelContext) private var dbContext
    @State var sgvm: SynonymGameViewModel = SynonymGameViewModel()
    @State var dataForRound: SynonymGameDataForOneRound
    @Query private var pairs: [PersistedSynonymPair]
    var dbFound: Bool { pairs.count > 0 }

    var body: some View {
        
    
        NavigationStack{
            VStack{
                //MARK : Main content
                SynonymsInfoBarView()
                ForEach(dataForRound.preparedSyns){prepSyn in
                    SynGameMainButtonView(prepSyn: prepSyn)
                }
            }
            .navigationTitle("Chercher l'intrus")
            .navigationBarTitleDisplayMode(.inline)
            
            .toolbar{
                // montrer/\ un bouton permettant pour aller à l'interface de population de la base de données pour Synonymes
                if !dbFound {
                    ToolbarItem(placement: .topBarLeading){
                        NavigationLink{
                            SynGamePopulateDBView()
                        } label : {
                            Text("Populate DB")
                        }.buttonStyle(.borderedProminent)
                            .tint(.blue)
                    }
                }
                
                //MARK: bouton pour Next round
                ToolbarItem(placement: .topBarTrailing){
                    Button {
                        prepareNextRound()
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

extension SynonymesView{
    func prepareNextRound() -> SynonymGameDataForOneRound {
        let newData = SynonymGameViewModel.prepareOneSynGameRound()
        guard !newData.isEmpty else { return sgvm.bootstrapData }
        dataForRound = newData[0]
        sgvm.showIncorrectChoice = false
        sgvm.showCorrectLabel = false
        sgvm.showExplanation = false
        sgvm.showCorrectOverlay = false
        sgvm.showIncorrectOverlay = false
        sgvm.stopTimer()
        print("timer stopped")
        sgvm.timeExpired = false
        sgvm.runTimer()
        return dataForRound

    }
}
// need func - on timeout -> display change, show explanation

#Preview {
    // preview avec des données hard-codées, sans exploitation de SwiftData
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


