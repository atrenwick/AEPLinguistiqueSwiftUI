//
//  IntrusGameLauncherView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-08.
//

import SwiftUI

struct IntrusGameLauncherView: View{
    @State private var igvm: IntrusGameViewModel?
    
    var body: some View {
        if let igvm {
            IntrusGameMainView()
                .environment(igvm)
        } else {
            ZStack{
                Color.bleuIndigo15.opacity(0.5).ignoresSafeArea()
                    VStack{
                        Text("Choisir le niveau").font(.title)
                        
                        ForEach(SynonymLevel.allCases){ level in
                            Button{
                                igvm = IntrusGameViewModel(level: level)
                            } label: {
                                Text(level.displayName)
                                    .fontWeight(.bold)
                                    .font(.system(size: 36))
                                    .padding(20)
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.glassProminent)
                            .padding(.vertical, 20)
                            .padding(.horizontal, 60)
                            .tint(.violet100)
                        }
                }
            }
        }
    }
}
#Preview {
    IntrusGameLauncherView()
}
