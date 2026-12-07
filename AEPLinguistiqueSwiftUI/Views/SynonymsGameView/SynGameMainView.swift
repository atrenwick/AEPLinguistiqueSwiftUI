//
//  SynonymesView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI
import SwiftData

enum DataSource: String, Identifiable, CaseIterable {
    var id: Self { self }
    case manual
    case auto
}

struct SynonymesView: View {
/*
 load from environment cf state when integrated into tab bar
 @Environment(SynonymGameViewModel.self) internal var model
*/
    @Environment(\.modelContext) private var dbContext
    @State var sgvm: SynGameViewModel = SynGameViewModel()
//    @State var dataForRound: SynonymGameDataForOneRound
    @Query private var pairs: [PersistedSynonymPair]
    var dbFound: Bool { pairs.count > 0 }
    var arrayFromAuto: [SynonymPair] {
        pairs.map { $0.toStruct}
    }
    
    let timerVoffset: CGFloat = CGFloat(65)
    var body: some View {
        NavigationStack{
            ZStack{
                Color.bleuIndigo100.ignoresSafeArea()

                VStack{
                    //MARK : Main content
                    SynGameInfoBarView(timerVoffset: timerVoffset)
                    ForEach(sgvm.dataForRound.preparedSyns){prepSyn in
                        SynGameMainButtonView(prepSyn: prepSyn)
                    }
                }
                .navigationTitle("Chercher l'intrus")
                .navigationBarTitleDisplayMode(.inline)
                
                .toolbar{
                    // montrer un bouton permettant pour aller à l'interface de population de la base de données pour Synonymes
                    if !dbFound {
                        ToolbarItem(placement: .topBarLeading){
                            SynGameToolbarLoadDBButtonView()
                        }
                    }
                    
                    //MARK: bouton pour Next round
                    ToolbarItem(placement: .topBarTrailing){
                        SynGameNextButtonView()
                    }
                }
                .sheet(isPresented: $sgvm.showExplanation ){
                    SynGameExplanationSheetView(dataForRound: sgvm.dataForRound)
                        .presentationDetents([.fraction(0.25)])
                }
            }.environment(sgvm)
                .onAppear {
                    sgvm.runTimer(sgvm.getTvalue(data: sgvm.dataForRound))
                }
            
            // timeup overlay::
                .overlay(alignment: .center){
                    if sgvm.readTimeExpired() {
                        SynGameTimeUpOverlayView()
                            .task { await sgvm.waitToHideTimeup()}
                    }
                }
        }
        
    } // close view
}



#Preview {
    SynonymesView()
}

//{
//    //delay 3 adn flip bool
//    do {
//        sgvm.showTimeup = false
//    }
//    catch { return }          // cancelled: exit, don't continue
//    
//    
//}

