//
//  SynonymesView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-30.
//

import SwiftUI

struct SynonymsInfoBarView: View {
    @Binding var currentScore: Int
    @Binding var currentStreak : Int
    var body: some View{
        HStack{
            VStack{
                Text(String(currentScore))
                Text("Score")
            }
            Spacer()
            VStack{
                Text(String(currentStreak))
                Text("Streak")
            }
            Spacer()
            VStack{
                Text("0:06s")
                Text("Time")
            }
        }.padding(10)
    }
}
//    .onAppear {
//        dataForRound = prepareSynonyms(synList: synList, intrus: intrus)
//    }


struct SynonymesView: View {
    let dataForRound: SynonymGameDataForOneRound

    @State var currentScore: Int = 0
    @State var currentStreak: Int = 0
    @State var timeRemaining: Int = 10
    @State var selectedItem: PreparedSynonym?
    @State var showCorrectLabel: Bool = false
    @State var showIncorrectChoice: Bool = false
    

    var body: some View {
        NavigationStack{
            SynonymsInfoBarView(currentScore: $currentScore, currentStreak: $currentStreak)
            
            ForEach(dataForRound.preparedSyns){prepSyn in
                Button {
                    selectedItem = prepSyn
                    if let selectedItem {
                        if selectedItem.isIntrus{
                            print("Success")
                            showCorrectLabel = true
                        } else {
                            print("Fail")
                            if selectedItem == prepSyn {
                                showIncorrectChoice = true
                            }
                            showCorrectLabel = true
                        }
                    }
                    itemSelected()
                } label: {
                    Text(prepSyn.word)
                        .fontWeight(.bold)
                        .font(.system(size: 18))
                        .padding(.horizontal, 20)
                        .padding(.vertical, 30)
                        .frame(maxWidth:  .infinity)
                }.buttonStyle(.borderedProminent)
                    .padding(20)
                
                // overlay to show incorrect selection
                .overlay(alignment: .topTrailing) {
                    if  showIncorrectChoice && !prepSyn.isIntrus  {
                        IncorrectLabelOverlayView()
                    }
                }
                // overlay to show correct answer
                    .overlay(alignment: .topTrailing) {
                        if showCorrectLabel && prepSyn.isIntrus {
                            CorrectLabelOverlayView()
                        }
                    }
            }
            .navigationTitle("Chercher l'intrus")
            .navigationBarTitleDisplayMode(.inline)
        }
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
            showIncorrectChoice = true
        }
    }

    
}

#Preview {
    let synList: [String] = ["Képi", "Casquette", "Haut de forme"]
    let intrus: String = "Chaussure"
    let dataForRound = prepareSynonyms(synList: synList, intrus: intrus)
    SynonymesView(dataForRound: dataForRound)
}

func prepareSynonyms(synList: [String], intrus: String)-> SynonymGameDataForOneRound{
    var preparedSyns: [PreparedSynonym] = []
    for syn in synList{
        preparedSyns.append(
        PreparedSynonym(word: syn, isIntrus: false)
            )
    }

    let intrusPrepared = PreparedSynonym(word: intrus, isIntrus: true)
    let intrusID = intrusPrepared.id
    preparedSyns.append(intrusPrepared)

    return SynonymGameDataForOneRound(
        preparedSyns: preparedSyns.shuffled(),
        intrusID: intrusID
    )
}



struct SynonymGameDataForOneRound{
    let preparedSyns: [PreparedSynonym]
    let intrusID: UUID
}

struct PreparedSynonym:  Identifiable, Hashable{
    let id = UUID()
    let word: String
    let isIntrus: Bool
}

struct CorrectLabelOverlayView: View {
    var body: some View {
    
        Image(systemName: "checkmark.seal.fill")
            .font(.system(size: 36))
            .foregroundStyle(.white)
            .padding(4)
            .background(Circle().fill(.green))
            .offset(x: -30, y: -8)
    }

}

struct IncorrectLabelOverlayView: View {
    var body: some View {
        
        Text("X")
            .font(.system(size: 48))
            .foregroundStyle(.white)
            .padding(4)
            .background(Circle().fill(.red))
            .offset(x: -30, y: -8)
    }
}

