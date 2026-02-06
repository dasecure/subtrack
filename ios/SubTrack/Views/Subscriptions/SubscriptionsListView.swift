import SwiftUI

struct SubscriptionsListView: View {
    @State private var subscriptions = Subscription.samples
    @State private var searchText = ""
    @State private var selectedFilter: FilterOption = .all
    @State private var showAddSheet = false
    
    enum FilterOption: String, CaseIterable {
        case all = "All"
        case active = "Active"
        case cancelled = "Cancelled"
    }
    
    var filteredSubscriptions: [Subscription] {
        var result = subscriptions
        
        // Filter by status
        switch selectedFilter {
        case .all:
            break
        case .active:
            result = result.filter { $0.status == .active }
        case .cancelled:
            result = result.filter { $0.status == .cancelled }
        }
        
        // Filter by search
        if !searchText.isEmpty {
            result = result.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
        
        return result
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredSubscriptions) { subscription in
                    NavigationLink(destination: SubscriptionDetailView(subscription: subscription)) {
                        SubscriptionRow(subscription: subscription)
                    }
                }
                .onDelete(perform: deleteSubscription)
            }
            .listStyle(.insetGrouped)
            .searchable(text: $searchText, prompt: "Search subscriptions")
            .navigationTitle("Subscriptions")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                
                ToolbarItem(placement: .navigationBarLeading) {
                    Menu {
                        Picker("Filter", selection: $selectedFilter) {
                            ForEach(FilterOption.allCases, id: \.self) { option in
                                Text(option.rawValue).tag(option)
                            }
                        }
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease")
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddSubscriptionView()
            }
        }
    }
    
    private func deleteSubscription(at offsets: IndexSet) {
        subscriptions.remove(atOffsets: offsets)
    }
}

struct SubscriptionRow: View {
    let subscription: Subscription
    
    var body: some View {
        HStack(spacing: 12) {
            // Icon
            Text(subscription.category.icon)
                .font(.title2)
                .frame(width: 44, height: 44)
                .background(Color(.tertiarySystemFill))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            // Info
            VStack(alignment: .leading, spacing: 2) {
                Text(subscription.name)
                    .font(.headline)
                
                Text(subscription.category.rawValue)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            // Amount & Cycle
            VStack(alignment: .trailing, spacing: 2) {
                Text(subscription.amount as NSDecimalNumber, formatter: currencyFormatter)
                    .font(.system(.headline, design: .rounded))
                
                Text(subscription.billingCycle.shortName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
    
    private var currencyFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter
    }
}

#Preview {
    SubscriptionsListView()
}
