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

                Text("Trouve la définition")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.bottom, 8)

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
                        showHint: $viewModel.showHint
                    )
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

                                    withAnimation {
                                        cardOffset.width = 600
                                    } completion: {
                                        cardOffset = .zero
                                        viewModel.nextCard()
                                    }

                                } else if cardOffset.width < -100 {

                                    viewModel.answers[viewModel.currentCard] = false

                                    withAnimation {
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
                    .onTapGesture {
                        viewModel.isFlipped.toggle()
                        viewModel.showHint = false
                    }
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

                                    withAnimation {
                                        cardOffset.width = 600
                                    } completion: {
                                        cardOffset = .zero
                                        viewModel.nextCard()
                                    }

                                } else if cardOffset.width < -100 {

                                    viewModel.answers[viewModel.currentCard] = false

                                    withAnimation {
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
                }
            }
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
