//
//  FlashcardView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 30/11/2026.
//

import SwiftUI

struct FlashcardView: View {
    @State private var currentCard = 4   // change à chaque carte
    let totalCards = 10                  // ne change pas pendant la partie
    
    var body: some View {
        ZStack{
            Color(.systemGray6)
                .ignoresSafeArea()
            
            //Début Grande VStack
            VStack(alignment: .leading){
             
                HStack{
                    ProgressView(value: 4, total: 10)
                      
                        .scaleEffect(x:1, y: 2)
                    Text("4/10")
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.white, in: Capsule())
                        
                }
                Text("Mot à deviner")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.vertical, 16)
                
          
                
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
                            .padding(.vertical, 12)
                        
                        
                            .frame(width: 150)
                            .background(.white, in: RoundedRectangle(cornerRadius: 12))
                            .padding(.bottom, 24)
                            .foregroundStyle(.indigo)
                            .font(.title2)
                            .fontWeight(.bold)
                            .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
                        
                        Spacer()
                        
                    }
                    HStack{
                        VStack(alignment: .center){
                            
                            
                            Image(systemName: "lock")
                                .padding()
                                .background(.indigo .opacity(0.6), in: Circle())
                                            
                            Text("Définition cachée")
                                
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                            
                            
                                .foregroundStyle(.indigo)
                                .font(.title2)
                                .fontWeight(.bold)
                            Text ("Essaie de retrouver le sens du mot avant de révéler la réponse")
                                .multilineTextAlignment(.center)
                           
                            
                        }
                        .padding(32)
                        .frame(maxWidth: .infinity)
                        .background(.white, in: RoundedRectangle(cornerRadius: 12))
                        .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
                        
                    }
                }//Fin vignette
                .padding(.vertical, 32)
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity, alignment: .top)
                .background(Color.indigo .opacity(0.8), in: RoundedRectangle(cornerRadius: 20))
                .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
                
                
                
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

