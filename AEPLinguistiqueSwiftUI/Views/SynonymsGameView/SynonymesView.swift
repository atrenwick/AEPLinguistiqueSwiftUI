//
//  SynonymesView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI

struct SynonymesView: View {
//    @Environment(SynonymGameViewModel.self) internal var model
    @State var sgvm: SynonymGameViewModel = SynonymGameViewModel()
    
    let dataForRound: SynonymGameDataForOneRound
    var body: some View {
        
        NavigationStack{
            SynonymsInfoBarView(currentScore: $sgvm.currentScore, currentStreak: $sgvm.currentStreak)
            
            ForEach(dataForRound.preparedSyns){prepSyn in
                SynGameMainButtonView(prepSyn: prepSyn, sgvm: $sgvm)
                    
            }
            .navigationTitle("Chercher l'intrus")
            .navigationBarTitleDisplayMode(.inline)
        }
    }


}

#Preview {
    let synList: [String] = ["Képi", "Casquette", "Haut de forme"]
    let intrus: String = "Chaussure"
    let dataForRound = SynonymGameViewModel.prepareSynonyms(synList: synList, intrus: intrus)
    SynonymesView(dataForRound: dataForRound)
}






