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
