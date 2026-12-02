//
//  FlashCardView2.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 30/11/2026.
//





import SwiftUI

struct FlashcardView2: View {
    
    @State private var currentCard = 2 // change à chaque carte
    
    let totalCards = 5 // ne change pas pendant la partie
    
    @ScaledMetric(relativeTo: .largeTitle) private var wordSize = 44.0
    
    @State private var isFlipped: Bool = false
    @State private var showHint: Bool = false
    
    var body: some View {
        
        ZStack(alignment: .top) {
            
            Color(.systemGray6)
                .ignoresSafeArea()
            
            //Début Grande VStack
            
            VStack(alignment: .leading) {
                
                HStack {
                    
                    ProgressView(value: 2, total: 5)
                        .scaleEffect(x: 1, y: 2)
                    
                    Text("2/5")
                        .padding(.horizontal, 16)
                    
                }
                .padding(.bottom, 32)
                .layoutPriority(1)
                
                Text("Trouve la définition")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.bottom, 8)
                
                
                //Début de la grande card
                
                //Condition pour retourner la vignette et voir le verso de la card
                
                //Recto de la card
                
                if (isFlipped == false) {
                    
                    VStack {
                        
                        HStack {
                            
                            Text("adjectif")
                                .font(.title2)
                                .foregroundStyle(.white)
                            
                            Spacer()
                            Image(systemName: "lightbulb")
                                .padding(14)
                                .background(.accent.opacity(0.25), in: Circle())
                                .overlay(
                                    Circle()
                                        .stroke(.jade100, lineWidth: 0.6)
                                ) .foregroundStyle(.accent)
                            Image(systemName: "speaker.wave.3")
                                .padding(12)
                                .background(.white.opacity(0.15), in: Circle())
                                .overlay(
                                    Circle()
                                        .stroke(.white.opacity(0.35), lineWidth: 0.6)
                                ) .foregroundStyle(.white)
                        }
                       
                        
                        Text("émerveillé")
                            .font(.system(size: wordSize, weight: .semibold, design: .serif))
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                        
                        Text("/e.mɛʁ.ve.je/")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .padding(.bottom, 24)
                        
                        
                        HStack {
                            
                            VStack(alignment: .center) {
                                
                                VStack {
                                    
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
                                .padding(.bottom, 16)
                                
                                HStack {
                                    
                                    Image(systemName: "eye")
                                    
                                    Text("Voir la définition")
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 16)
                                        //.padding(.vertical, 8)
                                        .font(.title2)
                                        .fontWeight(.bold)
                                    
                                }
                                .foregroundStyle(.white)
                                
                            }
                            .padding(.vertical, 24)
                            .padding(.horizontal, 12)
                            .frame(maxWidth: .infinity)
                            .background(
                                .white.opacity(0.2),
                                in: RoundedRectangle(cornerRadius: 12)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(.white.opacity(0.35), lineWidth: 0.6)
                            )
                            .compositingGroup()
                            .shadow(color: .black.opacity(0.3),
                                    radius: 5, x: -10, y: 7)
                            .onTapGesture {
                                isFlipped.toggle()
                            }
                            
                        
                        
                        }
                        
                    } //Fin vignette
                    
                    .padding(.top, 12)
                    .padding(.bottom, 32)
                    .padding(.horizontal, 16)
                    .frame(maxWidth: .infinity, alignment: .top)

                    // Fond dégradé
                    .background(
                        LinearGradient(
                            colors: [
                                .violet100.opacity(0.85),
                                .violet100,
                                .bleuIndigo100
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        in: RoundedRectangle(cornerRadius: 20)
                    )

                    // Bordure lumineuse
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(.white.opacity(0.35), lineWidth: 1)
                    )

                    // Ombre de la carte
                    .compositingGroup()
                    .shadow(
                        color: .violet100.opacity(0.35),
                        radius: 8,
                        x: 0,
                        y: 6
                    )
                    
                } else {
                    
//------------------- VERSO DE LA CARD ----------------------------
                    
                    VStack  {
                        
                        // Nature grammaticale et bouton audio
                        
                        HStack {
                            
                            Text("adjectif")
                                .font(.title2)
                                .foregroundStyle(.white)
                            
                            Spacer()
                           
                            Image(systemName: "speaker.wave.3")
                                .padding(12)
                                .background(.white.opacity(0.15), in: Circle())
                                .overlay(
                                    Circle()
                                        .stroke(.white.opacity(0.35), lineWidth: 0.6)
                                ) .foregroundStyle(.white)
                                
                        }
                        
                        // Mot recherché
                        
                        Text("émerveillé")
                            .font(.system(
                                size: wordSize,
                                weight: .semibold,
                                design: .serif
                            ))
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                        
                        // Phonétique
                        
                        Text("/e.mɛʁ.ve.je/")
                            .font(.title2)
                            .foregroundStyle(.white.opacity(0.85))
                            .padding(.bottom, 24)
                        
                        // Début de l'encart pour la définition
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Définition")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .tracking(3)
                                .foregroundStyle(.jade100)
                            
                            Text("Très surpris et heureux devant quelque chose de très beau.")
                                .font(.title3)
                                .fontWeight(.medium)
                                .foregroundStyle(.white)
                                .lineLimit(nil)
                                .fixedSize(horizontal: false, vertical: true)
                                .layoutPriority(1)
                            
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)

                        // Encart pour l'exemple
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Exemple")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .tracking(3)
                                .foregroundStyle(.jade100)
                            
                            Text("Les enfants étaient **émerveillés** devant le feu d'artifice.")
                                .font(.title3)
                                  .italic()
                                  .foregroundStyle(.white)
                                  .lineLimit(nil)
                                  .fixedSize(horizontal: false, vertical: true)
                                  .layoutPriority(1)
                            
                        }
                        .padding(.vertical, 16)
                        .padding(.horizontal, 12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        // Background de l'encart
                        
                        .background(
                            .white.opacity(0.2),
                            in: RoundedRectangle(cornerRadius: 12)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(.white.opacity(0.35), lineWidth: 0.6)
                        )
                        .compositingGroup()
                        .shadow(
                            color: .black.opacity(0.3),
                            radius: 5,
                            x: -10,
                            y: 7
                        )
                        
                        HStack(spacing: 48) {

                            // Bouton À revoir
                            VStack(spacing: 8) {

                                Image(systemName: "xmark")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .padding(16)
                                    .background(.red, in: Circle())

                                Text("À revoir")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }.foregroundStyle(.white)

                            // Bouton Je le savais
                            VStack(spacing: 8) {

                                Image(systemName: "checkmark")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .padding(16)
                                    .background(.green, in: Circle())

                                Text("Je le savais")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }.foregroundStyle(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 16)
                        
                    } //Fin de la vignette
                    
                    .padding(.top, 12)
                    .padding(.bottom, 32)
                    .padding(.horizontal, 16)
                    .frame(maxWidth: .infinity, alignment: .top)
                    
                   
                    
                    // Fond lavande de la grande card
                    
                    // Fond dégradé du verso
                    .background(
                        LinearGradient(
                            colors: [
                                .violet100.opacity(0.85),
                                .violet100,
                                .bleuIndigo100
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        in: RoundedRectangle(cornerRadius: 20)
                    )

                    // Bordure violette
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(.violet100.opacity(0.35), lineWidth: 1)
                    )

                    // Ombre de la grande carte au verso
                    .compositingGroup()
                    .shadow(
                        color: .violet100.opacity(0.35),
                        radius: 8,
                        x: 0,
                        y: 6
                    ).onTapGesture {
                        isFlipped.toggle()
                    }
                    
                }
                
                //Fin de la grande card
                
                
                if (isFlipped == false) {
                    
                    HStack(alignment: .center) {

                        Spacer()

                    }
                    .padding(.top, 16)
                    .font(.title3)
                    .foregroundStyle(.bleuIndigo100)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        showHint.toggle()
                    }
                    
                }
                
                //Spacer()
                
            } //Fin de la grande VStack
            .padding(.horizontal, 16)
            .frame(maxHeight: .infinity, alignment: .top)
            
        }
        .navigationTitle("Flashcards")
        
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
        
    }
    .tint(.green)
    
}
