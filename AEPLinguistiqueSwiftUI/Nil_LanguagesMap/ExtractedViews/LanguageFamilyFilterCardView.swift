//
//  LanguageFamilyFilterCardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-04.
//
// Partie commencée par Eugenia, mais non aboutie suite à son départ
//
//import SwiftUI
//
//struct LanguageFamilyFilterCardView: View {
//    let family: LanguageFamilyFilter
//    let isSelected: Bool
//    let action: () -> Void
//    
//    var body: some View {
//        Button(action: action) {
//            VStack(alignment: .leading, spacing: 10) {
//                Image(systemName: family.iconName)
//                    .font(.title3)
//                    .foregroundStyle(isSelected ? .white : .bleuIndigo100)
//                
//                Text(family.rawValue)
//                    .font(.caption)
//                    .fontWeight(.semibold)
//                    .foregroundStyle(isSelected ? .white : .navy100)
//                    .lineLimit(1)
//            }
//            .padding(.horizontal, 14)
//            .padding(.vertical, 12)
//            .frame(width: 104, alignment: .leading)
//            .background(
//                isSelected ? Color.bleuIndigo100 : Color.white,
//                in: RoundedRectangle(cornerRadius: 12)
//            )
//            .overlay(
//                RoundedRectangle(cornerRadius: 12)
//                    .stroke(isSelected ? .bleuIndigo100 : .navy100.opacity(0.1), lineWidth: 1)
//            )
//            .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
//        }
//        .buttonStyle(.plain)
//    }
//}
