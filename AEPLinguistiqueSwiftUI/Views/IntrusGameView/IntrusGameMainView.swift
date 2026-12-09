//
//  IntrusGameMainView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI
import SwiftData

struct IntrusGameMainView: View {
    @Environment(IntrusGameViewModel.self) internal var igvm
    @Environment(\.modelContext) private var dbContext
    @Query private var pairs: [PersistedIntrusPair]
    var dbFound: Bool { pairs.count > 0 }
    var arrayFromAuto: [IntrusPair] {
        pairs.map { $0.toStruct}
    }
    
    let timerVoffset: CGFloat = CGFloat(65)
    var body: some View {
        @Bindable var igvm = igvm
        NavigationStack{
            ZStack{
                Color.bleuIndigo15.opacity(0.5).ignoresSafeArea()
                VStack{
                    //MARK : Main content
                    IntrusGameInfoBarView(timerVoffset: timerVoffset)
                        .padding(10)
                    ForEach(igvm.dataForRound.preparedSyns){prepSyn in
                        IntrusGameMainButtonView(prepSyn: prepSyn)
                    }
                }
                .navigationTitle("Chercher l'intrus")
                .navigationBarTitleDisplayMode(.inline)
                
                .toolbar{
                    // bouton permettant pour aller à l'interface de population de la base de données pour Synonymes
                    if (!dbFound && !igvm.demotrue) {
                        ToolbarItem(placement: .topBarLeading){
                            IntrusGameToolbarLoadDBButtonView()
                        }
                    }
                    
                    //MARK: bouton pour Next round
                    ToolbarItem(placement: .topBarTrailing){
                        IntrusGameNextButtonView()
                    }
                }
                .sheet(isPresented: $igvm.showExplanation ){
                    IntrusGameExplanationSheetView(dataForRound: igvm.dataForRound)
                        .presentationDetents([.fraction(0.25)])
                }
            }.environment(igvm)
                .onAppear {
                    igvm.runTimer(igvm.getTvalue(data: igvm.dataForRound))
                }
            
            // timeup overlay::
                .overlay(alignment: .center){
                    if igvm.readTimeExpired() {
                        IntrusGameTimeUpOverlayView()
                            .task { await igvm.waitToHideTimeup()}
                    }
                }
        }
    } // close view
}

#Preview {
    @Previewable @State var previewigvm: IntrusGameViewModel = IntrusGameViewModel(level: .easy)
    IntrusGameMainView().environment(previewigvm)
}
