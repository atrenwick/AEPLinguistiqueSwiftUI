//
//  FlashcardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 30/11/2026.
//

import SwiftUI

struct FlashcardView: View {
    var body: some View {
        ZStack{
            Color(.systemGray6)
                .ignoresSafeArea()
            VStack(alignment: .leading){
                Text("Mot à deviner")
                    .font(.title2)
                    .fontWeight(.bold)
                Text("Lis le mot, puis essaie de te rappeler son sens")
                    .font(.title3)
                    .foregroundStyle(.gray)
                
                
                VStack(alignment: .leading) {
                    HStack{
                        Text("émerveillé")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Image(systemName:"speaker.wave.3")
                    }.foregroundStyle(.white)
                    
                    
                    Text("adjectif")
                        .foregroundStyle(.white)
                    HStack{
                        Spacer()
                        Text("Indice")
                        
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                        
                        
                            .frame(width: 150)
                            .background(.white, in: RoundedRectangle(cornerRadius: 12))
                            .padding()
                            .foregroundStyle(.indigo)
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                    }
                    HStack{
                        VStack(alignment: .center){
                            
                            
                            Image(systemName: "lock.circle")
                            Text("Définition cachée")
                            
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                            
                            
                                .foregroundStyle(.indigo)
                                .font(.title2)
                                .fontWeight(.bold)
                            Text ("Essaie de retrouver le sens du mot avant de révéler la réponse")
                                .multilineTextAlignment(.center)
                            
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.white, in: RoundedRectangle(cornerRadius: 16))
                        
                    }
                }//Fin vignette
                .padding()
                .frame(maxWidth:.infinity)
                .background(Color.indigo .opacity(0.9), in: RoundedRectangle(cornerRadius: 16))
                
                
                
                Spacer()
            }//Fin de la grande VStack
            .padding(.horizontal, 16)
            
            
        }.navigationTitle("Flashcards")
    }
}

#Preview {
    TabView {
        Tab("Tableau de bord", systemImage: "gauge") {
            NavigationStack {
                FlashcardView()
            }
        }
        Tab("Jeux", systemImage: "gamecontroller") {
            NavigationStack {
                FlashcardView()
            }
            
        }
        Tab("Recherche", systemImage: "magnifyingglass") {
            NavigationStack {
                FlashcardView()
            }
        }
        Tab("Paramètres", systemImage: "gear") {
            NavigationStack {
                FlashcardView()
            }
        }
    }.tint(.green)
}
