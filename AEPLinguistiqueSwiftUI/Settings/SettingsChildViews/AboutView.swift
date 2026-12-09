//
//  AboutView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 07/12/2026.
//

import SwiftUI

struct AboutView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {

                // Version de l'application
                Text("Version 1.0")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(.violet100)

                // Présentation de l'application
                Text("Application mobile conçue pour faciliter l’apprentissage du français de manière ludique et interactive.")
                    .multilineTextAlignment(.center)
                    .font(.body)

                Divider()

                // Équipe
                VStack(spacing: 12) {
                    Text("L’équipe de développement")
                        .fontWeight(.semibold)
                        
                    Text("Eugenia Kozyreva")
                    Text("Fabienne Bernard")
                    Text("Adam Renwick")
                    Text("Romain Confrere")
                }.font(.title2)
                    
                    .foregroundStyle(.violet100)

                Divider()

                // Contexte du projet
                VStack(spacing: 8) {
                    Text("Projet réalisé dans le cadre du programme")
                       

                    Text("Extended Apple Foundation Program")
                        

                    Text("Simplon · Décembre 2026")
                        
                }
                .multilineTextAlignment(.center)
                .font(.subheadline)
                Spacer()
            }
            .foregroundStyle(.navy100)
            .padding(24)
            .frame(maxWidth: .infinity)
            .background {
                LinearGradient(
                    colors: [.fauxBlanc50, .bleuIndigo15],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
            }
            .navigationTitle("À propos")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Fermer") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    AboutView()
}
