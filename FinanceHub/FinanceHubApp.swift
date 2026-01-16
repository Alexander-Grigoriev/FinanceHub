//
//  FinanceHubApp.swift
//  FinanceHub
//
//  Created by Alexandr Grigoriev on 16.01.2026.
//

import SwiftUI

@main
struct FinanceHubApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
