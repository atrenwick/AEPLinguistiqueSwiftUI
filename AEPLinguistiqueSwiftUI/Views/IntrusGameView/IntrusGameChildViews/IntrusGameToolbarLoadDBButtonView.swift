//
//  IntrusGameToolbarLoadDBButtonView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-04.
//
import SwiftUI

struct IntrusGameToolbarLoadDBButtonView: View {
    var body: some View {
        NavigationLink{
            IntrusGamePopulateDBView()
        } label : {
            Text("Populate DB")
                .foregroundStyle(.primary)
        }.buttonStyle(.glassProminent)
            .tint(.clear)
    }
}
