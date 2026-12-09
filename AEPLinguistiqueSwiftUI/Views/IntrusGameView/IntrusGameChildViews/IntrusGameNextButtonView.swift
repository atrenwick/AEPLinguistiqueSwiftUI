//
//  IntrusGameNextButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-04.
//

import SwiftUI
import SwiftData
struct IntrusGameNextButtonView: View {
    @Environment(IntrusGameViewModel.self) internal var igvm
    @Environment(\.modelContext) private var dbContext
    @Query private var pairs: [PersistedIntrusPair]
    var dbFound: Bool { pairs.count > 0 }
    var arrayFromAuto: [IntrusPair] {
        pairs.map { $0.toStruct}
    }

    var body: some View {
        Button {
            print("pairs :: \(pairs.count)")
            print(dbFound)
            print("\(arrayFromAuto.count)")
            if pairs.count > 0{
                print("loading from db25")
                igvm.prepareNextRound(data: pairs.map {$0.toStruct} )}
            else {
                print("loading from saved28")
                igvm.prepareNextRound(data: igvm.liveData)
            }

            
        } label: {
            Text("Suivant")
        }
        .buttonStyle(.borderedProminent)
        .tint(.accent)
    }
    
}
#Preview{
    @Previewable @State var igvmPreview: IntrusGameViewModel = IntrusGameViewModel(level: .easy)
    
    IntrusGameNextButtonView().modelContainer(for: PersistedIntrusPair.self, inMemory: true)
        .environment(igvmPreview)
}
