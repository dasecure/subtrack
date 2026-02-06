import SwiftUI

struct AddSubscriptionView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var amount = ""
    @State private var billingCycle: Subscription.BillingCycle = .monthly
    @State private var nextBillingDate = Date()
    @State private var category: Subscription.Category = .other
    @State private var notes = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Service name", text: $name)
                    
                    HStack {
                        Text("$")
                        TextField("Amount", text: $amount)
                            .keyboardType(.decimalPad)
                    }
                    
                    Picker("Billing cycle", selection: $billingCycle) {
                        ForEach(Subscription.BillingCycle.allCases, id: \.self) { cycle in
                            Text(cycle.rawValue.capitalized).tag(cycle)
                        }
                    }
                    
                    DatePicker("Next billing date", selection: $nextBillingDate, displayedComponents: .date)
                }
                
                Section {
                    Picker("Category", selection: $category) {
                        ForEach(Subscription.Category.allCases, id: \.self) { cat in
                            Label(cat.rawValue, systemImage: "").tag(cat)
                        }
                    }
                }
                
                Section("Notes") {
                    TextField("Optional notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Add Subscription")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        // Save subscription
                        dismiss()
                    }
                    .disabled(name.isEmpty || amount.isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddSubscriptionView()
}
