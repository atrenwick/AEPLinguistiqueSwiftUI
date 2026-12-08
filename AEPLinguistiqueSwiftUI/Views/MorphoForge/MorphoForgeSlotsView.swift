//
//  SlotsView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-08.
//
import SwiftUI

struct MorphoForgeSlotsView: View {
    let coreString: String
    @Binding var leftFrame: CGRect
    @Binding var rightFrame: CGRect

    var body: some View {
        HStack(spacing: 0) {
            MorphoForgeDropZoneView(frame: $leftFrame, hOffset: 150)//150)

            MorphoForgeImmobileChevronView(thisString: coreString, isTarget: true)
                .offset(x: 27)

            MorphoForgeDropZoneView(frame: $rightFrame, hOffset: -92)
            
        }
    }
}
