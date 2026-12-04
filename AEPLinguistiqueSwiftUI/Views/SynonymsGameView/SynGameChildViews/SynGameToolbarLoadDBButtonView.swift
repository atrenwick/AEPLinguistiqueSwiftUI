//
//  SynGameToolbarLoadDBButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-04.
//
import SwiftUI

struct SynGameToolbarLoadDBButtonView: View {
    var body: some View {
        NavigationLink{
            SynGamePopulateDBView()
        } label : {
            Text("Populate DB")
                .foregroundStyle(.primary)
        }.buttonStyle(.borderedProminent)
            .tint(.clear)
    }
}
