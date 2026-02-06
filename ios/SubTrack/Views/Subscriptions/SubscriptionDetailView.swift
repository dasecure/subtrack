import SwiftUI

struct SubscriptionDetailView: View {
    let subscription: Subscription
    @State private var showCancelConfirmation = false
    
    var body: some View {
        List {
            // Header
            Section {
                VStack(spacing: 16) {
                    Text(subscription.category.icon)
                        .font(.system(size: 60))
                        .frame(width: 80, height: 80)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    Text(subscription.name)
                        .font(.title2.bold())
                    
                    Text(subscription.category.rawValue)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    Text("\(subscription.amount as NSDecimalNumber, formatter: currencyFormatter) / \(subscription.billingCycle.displayName)")
                        .font(.system(.title, design: .rounded, weight: .semibold))
                        .padding(.top, 8)
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
            }
            
            // Details
            Section("Details") {
                LabeledContent("Next billing") {
                    if let date = subscription.nextBillingDate {
                        Text(date, style: .date)
                    } else {
                        Text("—")
                    }
                }
                
                LabeledContent("Payment method") {
                    Text("Visa ••••4242")
                }
                
                LabeledContent("Member since") {
                    Text("March 2023")
                }
                
                LabeledContent("Total spent") {
                    Text("$478.53")
                        .foregroundStyle(.secondary)
                }
            }
            
            // Actions
            Section("Actions") {
                Button {
                    // AI cancel action
                } label: {
                    Label("Cancel with AI", systemImage: "sparkles")
                }
                .tint(.purple)
                
                Button {
                    // Refund action
                } label: {
                    Label("Request Refund", systemImage: "dollarsign.arrow.circlepath")
                }
                
                Button {
                    // Reminder action
                } label: {
                    Label("Remind Before Renewal", systemImage: "bell")
                }
            }
            
            // Payment History
            Section("Payment History") {
                ForEach(0..<5) { index in
                    HStack {
                        Text(Calendar.current.date(byAdding: .month, value: -index, to: Date())!, style: .date)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text(subscription.amount as NSDecimalNumber, formatter: currencyFormatter)
                    }
                }
            }
            
            // Danger Zone
            Section {
                Button(role: .destructive) {
                    showCancelConfirmation = true
                } label: {
                    Label("Cancel Subscription", systemImage: "xmark.circle")
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog(
            "Cancel \(subscription.name)?",
            isPresented: $showCancelConfirmation,
            titleVisibility: .visible
        ) {
            Button("Cancel with AI", role: .none) {
                // AI cancel
            }
            Button("Cancel Manually", role: .destructive) {
                // Manual cancel
            }
            Button("Keep Subscription", role: .cancel) {}
        } message: {
            Text("Would you like AI to handle the cancellation for you?")
        }
    }
    
    private var currencyFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter
    }
}

#Preview {
    NavigationStack {
        SubscriptionDetailView(subscription: Subscription.samples[0])
    }
}
