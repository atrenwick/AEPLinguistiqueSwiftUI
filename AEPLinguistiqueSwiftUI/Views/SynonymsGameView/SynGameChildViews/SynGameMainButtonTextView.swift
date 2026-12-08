//  SynGameMainButtonTextView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.
//


import SwiftUI

struct SynGameMainButtonTextView: View{
    @Environment(SynGameViewModel.self) internal var sgvm

    let prepSyn: PreparedSynonym
    var body: some View {
        if sgvm.devtrue {
        Text("->\(prepSyn.isIntrus)")
            .fontWeight(.bold)
            .font(.system(size: 24))
            .foregroundStyle(prepSyn.isIntrus ? .black : .red)
    }
        Text(prepSyn.word)
            .fontWeight(.bold)
            .font(.system(size: 36))
            .lineLimit(1)
            .minimumScaleFactor(0.7)
            .padding(.horizontal, 20)
            .padding(.vertical, 20)
            .frame(maxWidth:  .infinity)
    }
}
