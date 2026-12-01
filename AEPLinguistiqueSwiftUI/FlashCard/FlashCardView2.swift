//
//  FlashCardView2.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 30/11/2026.
//



import SwiftUI

struct FlashcardView2: View {
    @State private var currentCard = 2   // change à chaque carte
    let totalCards = 5                 // ne change pas pendant la partie
    
    @ScaledMetric(relativeTo: .largeTitle) private var wordSize = 44.0
    
    @State private var isFlipped: Bool = false
    
    
    var body: some View {
        ZStack{
            Color(.systemGray6)
                .ignoresSafeArea()
            
            //Début Grande VStack
            VStack(alignment: .leading){
                
                HStack{
                    ProgressView(value: 2, total: 5)
                        .scaleEffect(x:1, y: 2)
                    Text("2/5")
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                }
                Text("Mot à deviner")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.vertical, 16)
                
                
         //Début de la grande card
                //Condition pour retourner la vignette et voir le verso de la card
                if(isFlipped == false) {
                    VStack {
                        
                        HStack{
                            Text("adjectif")
                            Spacer()
                            Image(systemName:"speaker.wave.3")
                                .padding()
                                .background(.white.opacity(0.15), in: Circle())
                                .overlay(
                                    Circle()
                                        .stroke(.white.opacity(0.35), lineWidth: 0.6)
                                )
                        }
                        .foregroundStyle(.white)
                        
                        
                        
                        
                        
                        
                        
                        Text("émerveillé")
                        
                            .font(.system(size: wordSize, weight: .semibold, design: .serif))
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                        Text("/e.mɛʁ.ve.je/")
                            .font(.title2)
                            .foregroundStyle(.white)
                        
                        Spacer()
                        
                        
                        HStack{
                            VStack(alignment: .center){
                                VStack{
                                    Capsule()
                                        .fill(.white.opacity(0.45))
                                        .frame(width: 260, height: 10)
                                    Capsule()
                                        .fill(.white.opacity(0.45))
                                        .frame(width: 200, height: 10)
                                    Capsule()
                                        .fill(.white.opacity(0.45))
                                        .frame(width: 150, height: 10)
                                }
                                .blur(radius: 3)
                                
                                
                                
                                Text ("Touche l'écran pour voir la définition")
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .foregroundStyle(.white)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                
                                
                            }
                            
                            .padding(24)
                            .frame(maxWidth: .infinity)
                            .background(.white .opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
                            .overlay(RoundedRectangle(cornerRadius: 12)
                                .stroke(.white.opacity(0.35), lineWidth: 0.6)
                            )
                            .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 7)
                            
                        }
                    }//Fin vignette
                    .padding(.vertical, 32)
                    .padding(.horizontal, 16)
                    .frame(maxWidth: .infinity, alignment: .top)
                    .background(.violet100 .opacity(0.9), in: RoundedRectangle(cornerRadius: 20))
                    .compositingGroup()
                    .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 7)
                } else {
                    
                    VStack {
                        
                        HStack{
                            Text("adjectif")
                            Spacer()
                            Image(systemName:"speaker.wave.3")
                                .padding()
                                .background(.white.opacity(0.15), in: Circle())
                                .overlay(
                                    Circle()
                                        .stroke(.white.opacity(0.35), lineWidth: 0.6)
                                )
                        }
                        .foregroundStyle(.white)
                        
                        
                        Text("émerveillé")
                        
                            .font(.system(size: wordSize, weight: .semibold, design: .serif))
                            .fontWeight(.bold)
                            .foregroundStyle(.navy100)
                        Text("/e.mɛʁ.ve.je/")
                            .font(.title2)
                            .foregroundStyle(.navy100)
                        
                        Spacer()
                        
                        
                        HStack{
                            VStack(alignment: .leading){
                                Text("Définition")
                                    .foregroundStyle(.violet100)
                                    .fontWeight(.bold)
                                
                                Text("Qui ressent une vive admiration ou un grand étonnement.")
                                    .multilineTextAlignment(.leading)
                                    //.padding(.horizontal, 10)
                                    .padding(.vertical, 8)
                                    .foregroundStyle(.navy100)
                                    .font(.title2)
                                    
                            }
                                
                            }
                            
                            .padding(24)
                            .frame(maxWidth: .infinity)
                            .background(.white .opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
                            .overlay(RoundedRectangle(cornerRadius: 12)
                                .stroke(.white.opacity(0.35), lineWidth: 0.6)
                            )
                            .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 7)
                            
                        
                    }//Fin vignette
                    .padding(.vertical, 32)
                    .padding(.horizontal, 16)
                    .frame(maxWidth: .infinity, alignment: .top)
                    .background(.bleuIndigo50 .opacity(0.9), in: RoundedRectangle(cornerRadius: 20))
                    .compositingGroup()
                    .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 7)
                    
                    
                }
                //Fin de la grande card
                
                
                
                HStack{
                    
                    Image(systemName:"x.circle")
                        .font(.title)
                        .padding()
                        .foregroundStyle(.red)
                    Spacer()
                    
                    Image(systemName:"lightbulb")
                    Text("Un indice ?")
                    Spacer()
                    
                    Image(systemName:"checkmark.circle")
                        .font(.title)
                        .padding()
                        .foregroundStyle(.green)
                    
                }
                
                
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
                    FlashcardView2()
                }
            }
            Tab("Jeux", systemImage: "gamecontroller") {
                NavigationStack {
                    FlashcardView2()
                }
                
            }
            Tab("Recherche", systemImage: "magnifyingglass") {
                NavigationStack {
                    FlashcardView2()
                }
            }
            Tab("Paramètres", systemImage: "gear") {
                NavigationStack {
                    FlashcardView2()
                }
            }
        }.tint(.green)
    }
    
    
    
