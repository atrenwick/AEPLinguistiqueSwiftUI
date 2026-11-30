//
//  SynonymesView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI

struct SynonymesView: View {
    let synList: [String] = ["Képi", "Casquette", "Haut de forme"]
    let intrus: String = "Chaussure"
    @State var currentScore: Int = 0
    @State var currentStreak: Int = 0
    @State var timeRemaining: Int = 10
    @State var prepSynList: [PreparedSynonym] = []
    @State var selectedItem: PreparedSynonym?
    @State var showCorrectLabel: Bool = false
    @State var showIncorrectLabel: Bool = false
    var body: some View {
        NavigationStack{
            HStack{
                Text("Score: \(currentScore)")
                Spacer()
                Text("Streak: \(currentStreak)")
                Spacer()
                Text("Time timeRemaining")
            }
            
            ForEach(prepSynList, id:\.self){prepSyn in
                
                Button {
                    // selectItem action
                    selectedItem = prepSyn
                    itemSelected()
                    print("tapped")
                } label: {
                    Text(prepSyn.word)
                        .fontWeight(.bold)
                        .font(.system(size: 18))
                        .padding(.horizontal, 20)
                        .padding(.vertical, 30)
                        .frame(maxWidth:  .infinity)
                }.buttonStyle(.borderedProminent)
                    .padding(20)
                
            }
            .navigationTitle("Chercher l'intrus")
            .navigationBarTitleDisplayMode(.inline)
        }
        // when view appears, run prepareSynonymsFunc
        .onAppear {
            prepSynList = prepareSynonyms(synList: synList, intrus: intrus)
        }
    }
    
    func prepareSynonyms(synList: [String], intrus: String)-> [PreparedSynonym]{
        var internalList: [PreparedSynonym] = []
        for syn in synList{
            internalList.append(
                PreparedSynonym(word: syn, isIntrus: false)
                )
        }
        internalList.append(
            PreparedSynonym(word: intrus, isIntrus: true)
            )
        return internalList.shuffled()
    }
    
    func itemSelected(){
        guard let selectedItem else { return }
        if selectedItem.isIntrus {
            currentScore += 1
            currentStreak += 1
            showCorrectLabel = true
        } else {
            currentStreak = 0
            showCorrectLabel = true
            showIncorrectLabel = true
        }
    }
    
}

#Preview {
    SynonymesView()
}

struct PreparedSynonym:  Identifiable, Hashable{
    let id = UUID()
    let word: String
    let isIntrus: Bool
}
