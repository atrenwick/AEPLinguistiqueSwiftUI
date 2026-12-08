//
//  SynGameMainView.swift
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

struct SynGameMainView: View {
/*
 load from environment cf state when integrated into tab bar
 @Environment(SynonymGameViewModel.self) internal var model
*/
    @Environment(SynGameViewModel.self) internal var sgvm
    @Environment(\.modelContext) private var dbContext
//    @State var sgvm: SynGameViewModel = SynGameViewModel()
//    @State var dataForRound: SynonymGameDataForOneRound
    @Query private var pairs: [PersistedSynonymPair]
    var dbFound: Bool { pairs.count > 0 }
    var arrayFromAuto: [SynonymPair] {
        pairs.map { $0.toStruct}
    }
    
    let timerVoffset: CGFloat = CGFloat(65)
    var body: some View {
        @Bindable var sgvm = sgvm
        NavigationStack{
            ZStack{
                Color.bleuIndigo15.opacity(0.5).ignoresSafeArea()
                VStack{
                    //MARK : Main content
                    SynGameInfoBarView(timerVoffset: timerVoffset)
                        .padding(10)
                    ForEach(sgvm.dataForRound.preparedSyns){prepSyn in
                        SynGameMainButtonView(prepSyn: prepSyn)
                    }
                }
                .navigationTitle("Chercher l'intrus")
                .navigationBarTitleDisplayMode(.inline)
                
                .toolbar{
                    // montrer un bouton permettant pour aller à l'interface de population de la base de données pour Synonymes
                    if (!dbFound && !sgvm.demotrue) {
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
//                    SynGameDiffChooserView()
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
    @Previewable @State var previewSgvm: SynGameViewModel = SynGameViewModel(level: .easy)
    SynGameMainView().environment(previewSgvm)
}

