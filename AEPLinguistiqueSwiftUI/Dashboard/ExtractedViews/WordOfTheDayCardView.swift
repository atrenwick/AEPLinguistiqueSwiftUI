//
//  WordOfTheDayCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//  Retravaillé un peu par Adam le 2026-12-08

import SwiftUI

struct WordOfTheDayCardView: View {
    @Environment(DashboardViewModel.self) var dvm
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Mot du Jour")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.navy100)
            
            Text(dvm.stats.wordOfTheDay.uppercased())
                .font(.title)
                .fontWeight(.heavy)
                .tracking(1)
                .foregroundStyle(.navy100)
            
            HStack(spacing: 14) {
                ForEach(dvm.stats.morphemes) { part in
                    VStack(spacing: 4) {
                        Text(part.morpheme)
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundStyle(.navy100)
                        Text(part.meaning)
                            .font(.caption)
                            .foregroundStyle(.navy100.opacity(0.75))
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .background(.violet50.opacity(0.65), in: RoundedRectangle(cornerRadius: 10))
                    .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
                }
            }
            
            Button{
                dvm.showOriginAlert = true
            } label: {
                Text("Explorer l'origine")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 10)
                    .background(.bleuIndigo100, in: RoundedRectangle(cornerRadius: 10))
            }
            .padding(.top, 4)
        }
        .padding(.vertical, 22)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
    }
}
