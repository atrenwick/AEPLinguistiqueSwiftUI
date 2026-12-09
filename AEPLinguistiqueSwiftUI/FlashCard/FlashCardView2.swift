//
//  FlashCardView2.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 30/11/2026.
//





import SwiftUI

struct FlashcardView2: View {

    @State private var viewModel = FlashcardViewModel()

    @State private var cardOffset: CGSize = .zero
   
    
    @State private var rotationAngle: Double = 0
   
    
    @AppStorage("showPhonetics") private var showPhonetics = true
    
    
    
    var body: some View {
        
        ZStack(alignment: .top) {
            
            Color(.systemGray6)
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                
                FlashcardProgressView(
                    currentCard: viewModel.currentCard,
                    totalCards: viewModel.totalCards,
                    answers: viewModel.answers
                )
                
                if !viewModel.isSessionFinished {
                    Text(viewModel.isFlipped ? "Solution" : "Trouve la définition")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .padding(.bottom, 8)
                }
                
                // Bilan de fin de session
                
                if viewModel.isSessionFinished {
                    
                    FlashcardResultView(
                        knownWordsCount: viewModel.knownWordsCount,
                        reviewWordsCount: viewModel.reviewWordsCount,
                        wordsToReview: viewModel.wordsToReview,
                        restartSession: viewModel.restartSession
                    )
                    
                    // Recto de la carte
                    
                } else if viewModel.isFlipped == false {
                    
                    FlashcardFrontView(
                        currentWord: viewModel.currentWord,
                        isSpeaking: viewModel.isSpeaking,
                        playAudio: viewModel.playAudio,
                        isFlipped: $viewModel.isFlipped,
                        showHint: $viewModel.showHint,
                        flipCard: {
                            withAnimation(.easeIn(duration: 0.25)) {
                                rotationAngle = 90
                            } completion: {
                                viewModel.isFlipped.toggle()
                                viewModel.showHint = false
                                rotationAngle = -90
                                
                                withAnimation(.easeOut(duration: 0.25)) {
                                    rotationAngle = 0
                                }
                            }
                        }
                    )
                    .contentShape(Rectangle())
                    
                    .rotation3DEffect(
                        .degrees(rotationAngle),
                        axis: (x: 0, y: 1, z: 0),
                        perspective: 0.0
                    )
                    .scaleEffect(rotationAngle == 0 ? 1.0 : 0.9)
                    .rotationEffect(.degrees(cardOffset.width / 20))
                    .offset(x: cardOffset.width)
                    .gesture(
                        DragGesture(coordinateSpace: .global)
                            .onChanged { value in
                                cardOffset = value.translation
                            }
                            .onEnded { value in
                                
                                if cardOffset.width > 100 {
                                    
                                    viewModel.answers[viewModel.currentCard] = true
                                    
                                    withAnimation(.easeOut(duration: 0.7)) {
                                        cardOffset.width = 600
                                    } completion: {
                                        cardOffset = .zero
                                        viewModel.nextCard()
                                    }
                                    
                                } else if cardOffset.width < -100 {
                                    
                                    viewModel.answers[viewModel.currentCard] = false
                                    
                                    withAnimation(.easeOut(duration: 0.7)) {
                                        cardOffset.width = -600
                                    } completion: {
                                        cardOffset = .zero
                                        viewModel.nextCard()
                                    }
                                    
                                } else {
                                    withAnimation {
                                        cardOffset = .zero
                                    }
                                }
                            }
                    )
                    
                    // Verso de la carte
                    
                } else {
                    
                    FlashcardBackView(
                        currentWord: viewModel.currentWord,
                        isSpeaking: viewModel.isSpeaking,
                        playAudio: viewModel.playAudio
                    )
                    .contentShape(Rectangle())
                    .simultaneousGesture(
                        TapGesture(count: 2)
                            .onEnded {
                                withAnimation(.easeIn(duration: 0.25)) {
                                    rotationAngle = 90
                                } completion: {
                                    viewModel.isFlipped.toggle()
                                    viewModel.showHint = false
                                    rotationAngle = -90
                                    
                                    withAnimation(.easeOut(duration: 0.25)) {
                                        rotationAngle = 0
                                    }
                                }
                            }
                    )
                    
                    .rotation3DEffect(
                        .degrees(rotationAngle),
                        axis: (x: 0, y: 1, z: 0),
                        perspective: 0.0
                    )
                    .scaleEffect(rotationAngle == 0 ? 1.0 : 0.9)
                    .rotationEffect(.degrees(cardOffset.width / 20))
                    .offset(x: cardOffset.width)
                    .gesture(
                        DragGesture(coordinateSpace: .global)
                            .onChanged { value in
                                cardOffset = value.translation
                            }
                            .onEnded { value in
                                
                                if cardOffset.width > 100 {
                                    
                                    viewModel.answers[viewModel.currentCard] = true
                                    
                                    withAnimation(.easeOut(duration: 0.7)) {
                                        cardOffset.width = 600
                                    } completion: {
                                        cardOffset = .zero
                                        viewModel.nextCard()
                                    }
                                    
                                } else if cardOffset.width < -100 {
                                    
                                    viewModel.answers[viewModel.currentCard] = false
                                    
                                    withAnimation(.easeOut(duration: 0.7)) {
                                        cardOffset.width = -600
                                    }completion: {
                                        cardOffset = .zero
                                        viewModel.nextCard()
                                    }
                                    
                                } else {
                                    withAnimation {
                                        cardOffset = .zero
                                    }
                                }
                            }
                    )
                }
                // Indications de swipe
                if !viewModel.isSessionFinished {
                    HStack (alignment: .center){
                        
                        //Swipe à gauche
                        HStack(spacing: 8){
                            Image(systemName: "arrow.uturn.left")
                            
                            VStack(alignment: .leading, spacing: 4) {
                                
                                Text("À réviser")
                                    .font(
                                        .subheadline)
                                    .fontWeight(.semibold)
                                //Text("Glisser à gauche")
                            }
                        }
                        Spacer()
                        
                        //Swipe droit
                        HStack(spacing: 8){
                            
                            VStack(alignment: .trailing, spacing: 4) {
                                
                                Text("Acquis")
                                    .font(
                                        .subheadline)
                                    .fontWeight(.semibold)
                                //Text("Glisser à droite")
                            }
                            Image(systemName: "arrow.uturn.right")
                                .foregroundStyle(.violet100)
                        }
                        
                    }
                    .foregroundStyle(.violet100)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .padding(.top, 16)
                }
            }
            .padding(.horizontal, 24)
            .frame(maxHeight: .infinity, alignment: .top)
        }
        .navigationTitle(viewModel.isSessionFinished ? "Bilan" : "Flashcards")
        .toolbarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    NavigationStack {
        FlashcardView2()
    }
}
