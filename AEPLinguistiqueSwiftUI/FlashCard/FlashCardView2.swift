//
//  FlashCardView2.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 30/11/2026.
//





import SwiftUI
import AVFoundation

struct FlashcardView2: View {
    
    @State private var currentCard = 2 // change à chaque carte
    
    let totalCards = 5 // ne change pas pendant la partie
    
    @ScaledMetric(relativeTo: .largeTitle) private var wordSize = 44.0
    
    @State private var isFlipped: Bool = false
    @State private var showHint: Bool = false
    @State private var isSpeaking: Bool = false
    @State private var synthesizer = AVSpeechSynthesizer()
    @State private var cardOffset: CGSize = .zero
    
    private var hintColor: Color {
        showHint ? .jade100 : .fauxBlanc100
    }
    
    private var speakerOnColor: Color {
        isSpeaking ? .jade100 : .fauxBlanc100
    }
    
    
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
                                .foregroundStyle(.fauxBlanc100)
                            
                            Spacer()
                            
                            //Icone indice (ampoule)
                            Button {
                                showHint.toggle()
                            } label: {
                                Image(systemName: showHint ? "lightbulb.fill" : "lightbulb")
                                    .frame(width: 44, height: 44)
                                    .background(
                                        hintColor.opacity(showHint ? 0.30 : 0.15),
                                        in: Circle()
                                    )
                                    .overlay(
                                        Circle()
                                            .stroke(hintColor.opacity(0.6), lineWidth: 0.6)
                                    ) .foregroundStyle(hintColor)
                            }
                            
                            
                            
                            
                            //Icone speaker
                            
                            Button {
                                isSpeaking.toggle()
                                
                                if isSpeaking {
                                    let utterance = AVSpeechUtterance(string: "émerveillé")
                                    utterance.voice = AVSpeechSynthesisVoice(language: "fr-FR")
                                    utterance.rate = 0.45
                                    utterance.pitchMultiplier = 1.1
                                    
                                    synthesizer.speak(utterance)
                                } else {
                                    synthesizer.stopSpeaking(at: .immediate)
                                }
                            } label: {
                                
                                Image(systemName: isSpeaking ? "speaker.wave.3" : "speaker.wave.3")
                                    .frame(width: 44, height: 44)
                                    .background(speakerOnColor.opacity(0.15), in: Circle())
                                    .overlay(
                                        Circle()
                                            .stroke( speakerOnColor.opacity(0.6), lineWidth: 0.6)
                                    ) .foregroundStyle(speakerOnColor)
                            }
                            
                        }
                        
                        
                        Text("émerveillé")
                            .font(.system(size: wordSize, weight: .semibold, design: .serif))
                            .fontWeight(.bold)
                            .foregroundStyle(.fauxBlanc100)
                        
                        Text("/e.mɛʁ.ve.je/")
                            .font(.title2)
                            .foregroundStyle(.fauxBlanc100)
                            .padding(.bottom, 24)
                        
                        
                        HStack {
                           
                            ZStack(alignment: .center) {
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    
                                    Text("Définition")
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .tracking(3)
                                        .foregroundStyle(.jade100)
                                        .blur(radius: 7)
                                    
                                    Text("Très surpris et heureux devant quelque chose de très beau.")
                                        .font(.title3)
                                        .fontWeight(.medium)
                                        .foregroundStyle(.fauxBlanc100)
                                        .lineLimit(nil)
                                        .fixedSize(horizontal: false, vertical: true)
                                        .layoutPriority(1)
                                        .blur(radius: 7)
                                        .accessibilityHidden(true)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                
                                VStack {
                                    HStack{
                                        Image(systemName: "hand.tap.fill")
                                        Text("2 fois")
                                    }
                                        Text("pour voir la définition")
                          
                                }
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 8)
                                .foregroundStyle(.fauxBlanc100)
        
                                .font(.title3)
                                .fontWeight(.semibold)
                            }
                        }
                        .padding(.vertical, 24)
                        .padding(.horizontal, 12)
                        .frame(maxWidth: .infinity, minHeight: 160, alignment: .center)
                        .background(
                            .fauxBlanc100.opacity(0.2),
                            in: RoundedRectangle(cornerRadius: 12)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(.fauxBlanc100.opacity(0.35), lineWidth: 0.6)
                        )
                        .compositingGroup()
                        .shadow(color: .black.opacity(0.3),
                                radius: 5, x: -10, y: 7)
                        .contentShape(Rectangle())
                        .onTapGesture(count:2) {
                            isFlipped.toggle()
                            showHint = false
                        }
                        
                        
                        
                    
                    
                    // Espace réservé à l'exemple du verso
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Indice")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundStyle(.jade100)
                        
                        Text("Synonyme : enchanté.")
                            .font(.title3)
                            .foregroundStyle(.fauxBlanc100)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .opacity(showHint ? 1 : 0)
                    
                    
                } //Fin vignette
                
                    .padding(.top, 12)
                    .padding(.bottom, 32)
                    .padding(.horizontal, 16)
                    .frame(maxWidth: .infinity)
                    .frame(height: 470, alignment: .top)
                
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
                            .stroke(.fauxBlanc100.opacity(0.35), lineWidth: 1)
                    )
                
             
                    // Ombre de la carte
                    .compositingGroup()
                    .shadow(
                        color: .violet100.opacity(0.35),
                        radius: 8,
                        x: 0,
                        y: 6
                    )
                    .rotationEffect(.degrees(cardOffset.width / 20))
                    .offset(x: cardOffset.width)
                    .gesture(
                        DragGesture(coordinateSpace: .global)
                            .onChanged { value in
                                cardOffset = value.translation
                            }
                            .onEnded { value in
                                withAnimation {
                                    if cardOffset.width > 100 {
                                        cardOffset.width = 600
                                        print("Je sais")
                                    } else if cardOffset.width < -100 {
                                        cardOffset.width = -600
                                        print("À revoir")
                                    } else {
                                        cardOffset = .zero
                                    }
                                }
                            }
                    )

                    } else {

                //---------------- VERSO DE LA CARD -------------------------
                
                VStack  {
                    
                    // Nature grammaticale et bouton audio
                    
                    HStack {
                        
                        Text("adjectif")
                            .font(.title2)
                            .foregroundStyle(.fauxBlanc100)
                        
                        Spacer()
                        
                        Image(systemName: "speaker.wave.3")
                            .frame(width: 44, height: 44)
                            .background(.fauxBlanc100.opacity(0.15), in: Circle())
                            .overlay(
                                Circle()
                                    .stroke(.fauxBlanc100.opacity(0.6), lineWidth: 0.6)
                            ) .foregroundStyle(.fauxBlanc100)
                        
                    }
                    
                    // Mot recherché
                    
                    Text("émerveillé")
                        .font(.system(
                            size: wordSize,
                            weight: .semibold,
                            design: .serif
                        ))
                        .fontWeight(.bold)
                        .foregroundStyle(.fauxBlanc100)
                    
                    // Phonétique
                    
                    Text("/e.mɛʁ.ve.je/")
                        .font(.title2)
                        .foregroundStyle(.fauxBlanc100.opacity(0.85))
                        .padding(.bottom, 24)
                    
                    
                    
                    // Début de l'encart pour la définition
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("Définition")
                          
                            .fontWeight(.semibold)
                            .tracking(1)
                            .foregroundStyle(.jade100)
                        
                        Text("Très surpris et heureux devant quelque chose de très beau.")
                           
                            .fontWeight(.medium)
                            .foregroundStyle(.fauxBlanc100)
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)
                            .layoutPriority(1)
                    }
                     .padding(.vertical, 8)
                    .padding(.horizontal, 12)
                    .font(.title2)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, minHeight: 160, alignment: .topLeading)
                    
                    
                    // Background de l'encart de définition
                    .background(
                        .fauxBlanc100.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(.fauxBlanc100.opacity(0.35), lineWidth: 0.6)
                    )
                    .compositingGroup()
                    .shadow(
                        color: .black.opacity(0.3),
                        radius: 5,
                        x: -10,
                        y: 7
                    )
                    
                    // Exemple
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("Exemple")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .tracking(3)
                            .foregroundStyle(.jade100)
                        
                        Text("Les enfants étaient **émerveillés** devant le feu d'artifice.")
                            .font(.title2)
                            .italic()
                            .foregroundStyle(.fauxBlanc100)
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)
                            .layoutPriority(1)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    
                    
                } //Fin de la vignette
                
                .padding(.top, 12)
                .padding(.bottom, 32)
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity)
                .frame(height: 470, alignment: .top)
                
                
                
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
                    showHint = false
                }
                .rotationEffect(.degrees(cardOffset.width / 20))
                .offset(x: cardOffset.width)
                .gesture(
                    DragGesture(coordinateSpace: .global)
                        .onChanged { value in
                            cardOffset = value.translation
                        }
                        .onEnded { value in
                            withAnimation {
                                if cardOffset.width > 100 {
                                    cardOffset.width = 600
                                    print("Je sais")
                                } else if cardOffset.width < -100 {
                                    cardOffset.width = -600
                                    print("À revoir")
                                } else {
                                    cardOffset = .zero
                                }
                            }
                        }
                )
                
            } //Fin de la grande card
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
