//
//  DropZone.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-08.
//
import SwiftUI

struct MorphoForgeDropZoneView: View {
    @Binding var frame: CGRect
    let hOffset: CGFloat
    var body: some View {
        MorphoForgeImmobileChevronView(thisString:"", isTarget: false)
            .offset(x: hOffset)
//            .frame(width: 100, height: 100)
//        Rectangle()
//            .stroke(.gray, style: StrokeStyle(lineWidth: 2, dash: [6, 4]))
//            .frame(width: 100, height: 140)
//            .offset(x: -20)
            .onGeometryChange(for: CGRect.self) { $0.frame(in: .global) } action: { frame = $0 }
    }
}
