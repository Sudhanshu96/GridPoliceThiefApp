//
//  GridPoliceThiefAppApp.swift
//  GridPoliceThiefApp
//
//  Created by Sudhanshu Vohra on 17/09/25.
//

import SwiftUI

@main
struct GridPoliceThiefAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
