//
//  SynGameNextButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-04.
//

import SwiftUI

struct SynGameNextButtonView: View {
    @Environment(SynGameViewModel.self) internal var sgvm
    
    var body: some View {
        Button {
            sgvm.prepareNextRound()
        } label: {
            Text("Next")
        }
        .buttonStyle(.borderedProminent)
        .tint(.green)
    }
    
}
