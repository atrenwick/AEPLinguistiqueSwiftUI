//
//  SynGameNextButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-04.
//

import SwiftUI
import SwiftData
struct SynGameNextButtonView: View {
    @Environment(SynGameViewModel.self) internal var sgvm
    @Environment(\.modelContext) private var dbContext
    @Query private var pairs: [PersistedSynonymPair]
    var dbFound: Bool { pairs.count > 0 }
    var arrayFromAuto: [SynonymPair] {
        pairs.map { $0.toStruct}
    }

    var body: some View {
        Button {
            print("pairs :: \(pairs.count)")
            print(dbFound)
            print("\(arrayFromAuto.count)")
            sgvm.prepareNextRound(data: pairs.map {$0.toStruct} )
        } label: {
            Text("Next")
        }
        .buttonStyle(.borderedProminent)
        .tint(.green)
    }
    
}
