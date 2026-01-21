import SwiftUI
import SharedDomain

struct ContentView: View {

    let sampleTransaction = FinanceTransaction(
        id: UUID(),
        date: .now,
        money: Money(amount: 12.50, currencyCode: "USD"),
        category: .groceries,
        merchant: "Whole Foods"
    )

    var body: some View {
        VStack(spacing: 8) {
            Text(sampleTransaction.merchant)
            Text("\(NSDecimalNumber(decimal: sampleTransaction.money.amount)) \(sampleTransaction.money.currencyCode)")
                .font(.caption)
        }
        .padding()
    }
}
