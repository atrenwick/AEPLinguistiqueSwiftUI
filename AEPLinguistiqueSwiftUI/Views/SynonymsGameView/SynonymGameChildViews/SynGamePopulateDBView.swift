//
//  SynGamePopulateDBView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.
//

import SwiftUI
import SwiftData
// NOTE : cette view est un outil qui permet de charger des données dans la dbContext
struct SynGamePopulateDBView: View {// }, dbPopulate {
    @Environment(\.modelContext) var dbContext
    @State var successCount: Int = 0
    @State var myresult: String = ""
    var body: some View{
        Button {
            // action
            addAll(inputArray: testDataArray)
            do {
                try dbContext.save()
                myresult = "success"
            } catch {
                myresult = "fail: \(error.localizedDescription)"
            }
            
        } label: {
            Text("Add all \(testDataArray.count) items to db")
        }.buttonStyle(.borderedProminent)
        
        Text("Success count = \(successCount)")
        Text(myresult)
        
        Button(action: printLocation){Text("Print location to console")}
    }
    
//}
//protocol dbPopulate{
//    var dbContext: ModelContext { get }
//    var successCount: Int { get set }
//    
//}
//
//extension dbPopulate{
    func addAll(inputArray: [SynonymPair]){
        for item in inputArray{
            dbContext.insert(item.asPersistentSP)
            successCount += 1
            print("Success \(successCount)")
            
        }
    }
    func printLocation(){
        print(dbContext.container.configurations.first?.url.path ?? "no url")
    }
}
//
//#Preview {
//    SynGamePopulateDBView()
//}
