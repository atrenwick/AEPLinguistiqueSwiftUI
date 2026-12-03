//
//  AEPLinguistiqueSwiftUIApp.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-27.
//

import SwiftUI
import SwiftData

@main
struct AEPLinguistiqueSwiftUIApp: App {
    let sgContainer: ModelContainer // container for data for Synonymes game

    var body: some Scene {
        WindowGroup {
//            ContentView()
            TabView{
                Tab("tab1", systemImage: "house"){ContentView()}
                Tab("tab2", systemImage: "book.pages.fill"){ContentView()}
                Tab("tab3", systemImage: "gear"){FlashcardView2()}
                Tab("tab4", systemImage: "scope"){SynonymesView(dataForRound: SynonymGameViewModel().bootstrapData)}
                Tab("tab5", systemImage: "xmark"){MotDetailView(mot: SampleData.coloriage)}
            }
            
        }.modelContainer(sgContainer)

        }
    init() {
        sgContainer = Self.makeSgContainer()
    }

    // si le container pour le jeu de synonymes existe, prépare-le pour l'init ci-dessus ; si le container n'existe pas, crée-le
    private static func makeSgContainer() -> ModelContainer {
        let schema = Schema([PersistedSynonymPair.self])
        let fm = FileManager.default

        do {
            let appSupport = try fm.url(for: .applicationSupportDirectory,
                                        in: .userDomainMask,
                                        appropriateFor: nil,
                                        create: true)
            let destination = appSupport.appending(path: "synonymsData.store")
            if fm.fileExists(atPath: destination.path){
                print("Found db in bundle")
            }
            // First launch only: seed from the bundled store if there is one.
            if !fm.fileExists(atPath: destination.path),
               let bundled = Bundle.main.url(forResource: "synonymsData", withExtension: "store") {
                try fm.copyItem(at: bundled, to: destination)
            }

            // If there was nothing to copy, this creates a new empty store.
            let config = ModelConfiguration(schema: schema, url: destination)
            return try ModelContainer(for: schema, configurations: config)
        } catch {
            print("Persistent store failed: \(error). Falling back to in-memory.")
            let memory = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
            return try! ModelContainer(for: schema, configurations: memory)
        }
    }

}

