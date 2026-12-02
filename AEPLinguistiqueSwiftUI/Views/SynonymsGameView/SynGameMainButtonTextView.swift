//  SynGameMainButtonTextView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.
//


import SwiftUI

struct SynGameMainButtonTextView: View{
    let prepSyn: PreparedSynonym
    var body: some View {
#if DEBUG
        Text("->\(prepSyn.isIntrus)")
            .fontWeight(.bold)
            .font(.system(size: 24))
#endif
        Text(prepSyn.word)
            .fontWeight(.bold)
            .font(.system(size: 24))
            .padding(.horizontal, 20)
            .padding(.vertical, 30)
            .frame(maxWidth:  .infinity)
    }
}
