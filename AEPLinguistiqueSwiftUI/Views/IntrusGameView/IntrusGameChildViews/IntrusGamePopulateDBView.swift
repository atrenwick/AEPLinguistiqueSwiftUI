//
//  IntrusGamePopulateDBView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-02.
//

import SwiftUI
import SwiftData
// NOTE : cette view est un outil qui permet de charger des données dans la dbContext
// dbContext.save() will save, then DeviceHub -> RClick, download container
// point sqlite3 to the main data store : foobarData.store ; it will deal with the associated temp files
///> ```sqlite3 pathToFolderOnMacOS/fooData.store "PRAGMA wal_checkpoint(TRUNCATE);"```
/*
(.venv) (base) foo@barMachine allup % sqlite3 /Users/username/Downloads/linguistique.AEPLinguistiqueSwiftUI/Library/Application\ Support/intrusData.store "PRAGMA wal_checkpoint(TRUNCATE);"
*/

struct IntrusGamePopulateDBView: View , dbPopulate {
    @Environment(\.modelContext) var dbContext
    @State var successCount: Int = 0
    @State var myresult: String = ""
    var body: some View{
        Button {
            // action
            addAll(inputArray: testDataVersion2)
            do {
                try dbContext.save()
                print("db saved")
                myresult = "success"
            } catch {
                myresult = "fail: \(error.localizedDescription)"
            }
            
        } label: {
            Text("Add all \(testDataVersion2.count) items to db")
        }.buttonStyle(.glassProminent)
        
        Text("Success count = \(successCount)")
        Text(myresult)
        
        Button(action: printLocation){Text("Print location to console")}
    }
    
}


protocol dbPopulate{
    var dbContext: ModelContext { get }
    var successCount: Int { get nonmutating set }
    
}

extension dbPopulate{
    func addAll(inputArray: [IntrusPair]){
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
//    IntrusGamePopulateDBView()
//}
