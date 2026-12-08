//
//  WordOfTheDayCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-02.
//
//
//import SwiftUI
//
//struct WordOfTheDayCardView: View {
//    let word: String
//    let morphemes: [MorphemePart]
//    let onExploreTap: () -> Void
//    
//    var body: some View {
//        VStack(spacing: 16) {
//            Text("Mot du Jour")
//                .font(.subheadline)
//                .fontWeight(.semibold)
//                .foregroundStyle(.navy100)
//            
//            Text(word)
//                .font(.title)
//                .fontWeight(.heavy)
//                .tracking(1)
//                .foregroundStyle(.navy100)
//            
//            HStack(spacing: 14) {
//                ForEach(morphemes) { part in
//                    VStack(spacing: 4) {
//                        Text(part.morpheme)
//                            .font(.subheadline)
//                            .fontWeight(.bold)
//                            .foregroundStyle(.navy100)
//                        
//                        Text(part.meaning)
//                            .font(.caption)
//                            .foregroundStyle(.navy100.opacity(0.75))
//                    }
//                    .padding(.horizontal, 18)
//                    .padding(.vertical, 10)
//                    .background(.violet50.opacity(0.65), in: RoundedRectangle(cornerRadius: 10))
//                    .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
//                }
//            }
//            
//            Button(action: onExploreTap) {
//                Text("Explorer l'origine")
//                    .font(.subheadline)
//                    .fontWeight(.semibold)
//                    .foregroundStyle(.white)
//                    .padding(.horizontal, 22)
//                    .padding(.vertical, 10)
//                    .background(.bleuIndigo100, in: RoundedRectangle(cornerRadius: 10))
//            }
//            .padding(.top, 4)
//        }
//        .padding(.vertical, 22)
//        .padding(.horizontal, 16)
//        .frame(maxWidth: .infinity)
//        .background(.white, in: RoundedRectangle(cornerRadius: 18))
//        .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
//    }
//}
