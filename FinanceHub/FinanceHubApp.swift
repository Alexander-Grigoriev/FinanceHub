import SwiftUI
import CorePersistence
import TransactionsFeature
import SharedDomain

@main
struct FinanceHubApp: App {

    private let stack = CoreDataStack(modelName: "FinanceModel", storeType: .persistent)
    private let repo: any TransactionsRepository

    init() {
        repo = TransactionsFeatureBuilder.makeRepository(stack: stack)
    }

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                TransactionsFeatureBuilder.makeScreen(repository: repo)
            }
        }
    }
}
