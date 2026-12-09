//
//  MinuteurProgressView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-07.
//

import SwiftUI

struct MinuteurProgressView: View {
    @Environment(IntrusGameViewModel.self) internal var igvm: IntrusGameViewModel?
    @Environment(MorphoForgeViewModel.self) internal var mfvm: MorphoForgeViewModel?
    let myLineWidth: CGFloat = CGFloat(5)
    let showTime = true
    let timerVoffset: CGFloat
    let timerVerbose = false
    
    var body: some View {
        if let vm = (igvm as (any MinuteurHelper)?) ?? mfvm{

            VStack{
                // main stack of superposed Circles and timer
            ZStack{
                Group{
                    GeometryReader { geometry in
                        Circle()
                            .stroke(Color.accent.opacity(0.2), lineWidth: myLineWidth)
                        Circle()
                            .trim(from: 0.0, to: min(1.0, vm.cgfFraction))
                            .stroke(
                                .accent,
                                style: StrokeStyle(lineWidth: myLineWidth, lineCap: .round),
                            )
                    }
                }.scaleEffect(1.0) // orig = 5.5
                    .rotationEffect(.degrees(270))
                    .offset(x: 0, y:(15 + 50 - timerVoffset))
                Text(vm.timeRemainingString)
                    .font(.system(size: 12)) // orig= 36
                    .fontWeight(.semibold)
                    .offset(x: 0, y:0) // orig = -520
            }
            .frame(
                maxWidth: 60,
                maxHeight: 60
            )
        }
        .onChange(of: vm.readtRemaining()){
            if timerVerbose {
                print("\(vm.tStep) :: \(vm.readtRemaining())")
            }
            
            withAnimation(.linear(duration: TimeInterval(vm.tStep))){
                vm.updatePercentage()
            }
        }
        
        }
        else {
            Text("Errror")
        }
    }
}

#Preview {
    MinuteurProgressView(timerVoffset: 0)
}
