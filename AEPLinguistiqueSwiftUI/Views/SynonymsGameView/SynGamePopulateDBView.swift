//
//  SynGamePopulateDBView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.
//

import SwiftUI
import SwiftData
// en cours de création :: permet d'ajouter des items au model contexe via un bouton : ca fonctionne dans le canevas, mais pas encore intégré aux autres vues…
//struct SynGamePopulateDBView: View {
//    @Environment(\.modelContext) var dbContext
//    @State var successCount: Int = 0
//
//    var body: some View{
//        Button {
//            // action
//            addAll(inputArray: testDataArray)
//            try? dbContext.save()
//        } label: {
//            Text("Add all \(testDataArray.count) items to db")
//        }.buttonStyle(.borderedProminent)
//        
//        Text("Success count = \(successCount)")
//    }
//    
//    func addAll(inputArray: [SynonymPair]){
//        for item in inputArray{
//            dbContext.insert(item.asPersistentSP)
//            successCount += 1
//            print("Success \(successCount)")
//            
//        }
//    }
//}

//
//#Preview {
//    SynGamePopulateDBView()
//}
