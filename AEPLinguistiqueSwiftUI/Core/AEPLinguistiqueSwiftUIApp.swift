//
//  AEPLinguistiqueSwiftUIApp.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-11-27.
//

import SwiftData
import SwiftUI

@main
struct AEPLinguistiqueSwiftUIApp: App {

    // MARK: - Properties & Init

    let igContainer: ModelContainer  // container for data for Intrus game

    init() {
        igContainer = Self.makeIgContainer()
    }

    // MARK: - Body

    var body: some Scene {
        WindowGroup {
            ContentView()
        }.modelContainer(igContainer)

    }

    // MARK: - Persistence Setup

    // si le container pour le jeu de synonymes existe, prépare-le pour l'init ci-dessus ; si le container n'existe pas, crée-le
    private static func makeIgContainer() -> ModelContainer {
        let schema = Schema([PersistedIntrusPair.self])
        let fm = FileManager.default

        do {
            let appSupport = try fm.url(
                for: .applicationSupportDirectory,
                in: .userDomainMask,
                appropriateFor: nil,
                create: true
            )
            let destination = appSupport.appending(path: "intrusData.store")
            if fm.fileExists(atPath: destination.path) {
                print("Found db in bundle")
            }
            // First launch only: seed from the bundled store if there is one.
            if !fm.fileExists(atPath: destination.path),
                let bundled = Bundle.main.url(
                    forResource: "intrusData",
                    withExtension: "store"
                )
            {
                try fm.copyItem(at: bundled, to: destination)
            }

            // If there was nothing to copy, this creates a new empty store.
            let config = ModelConfiguration(schema: schema, url: destination)
            return try ModelContainer(for: schema, configurations: config)
        } catch {
            print(
                "Persistent store failed: \(error). Falling back to in-memory."
            )
            let memory = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: true
            )
            return try! ModelContainer(for: schema, configurations: memory)
        }
    }
}
