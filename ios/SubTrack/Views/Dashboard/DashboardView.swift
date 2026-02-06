import SwiftUI

struct DashboardView: View {
    @State private var subscriptions = Subscription.samples
    
    private var monthlyTotal: Decimal {
        subscriptions.reduce(0) { $0 + $1.monthlyAmount }
    }
    
    private var activeCount: Int {
        subscriptions.filter { $0.status == .active }.count
    }
    
    private var upcomingRenewals: [Subscription] {
        subscriptions
            .filter { $0.nextBillingDate != nil }
            .sorted { ($0.nextBillingDate ?? .distantFuture) < ($1.nextBillingDate ?? .distantFuture) }
            .prefix(5)
            .map { $0 }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Monthly Spend Card
                    MonthlySpendCard(amount: monthlyTotal)
                    
                    // Stats Grid
                    HStack(spacing: 12) {
                        StatCard(
                            title: "Active",
                            value: "\(activeCount)",
                            icon: "checkmark.circle.fill",
                            color: .green
                        )
                        
                        StatCard(
                            title: "Unused",
                            value: "3",
                            icon: "exclamationmark.triangle.fill",
                            color: .orange
                        )
                    }
                    .padding(.horizontal)
                    
                    // Upcoming Renewals
                    VStack(alignment: .leading, spacing: 12) {
                        SectionHeader(title: "Upcoming Renewals", action: "See all")
                        
                        VStack(spacing: 0) {
                            ForEach(upcomingRenewals) { subscription in
                                NavigationLink(destination: SubscriptionDetailView(subscription: subscription)) {
                                    UpcomingRenewalRow(subscription: subscription)
                                }
                                
                                if subscription.id != upcomingRenewals.last?.id {
                                    Divider()
                                        .padding(.leading, 56)
                                }
                            }
                        }
                        .background(Color(.secondarySystemGroupedBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding(.horizontal)
                    }
                    
                    Spacer(minLength: 20)
                }
                .padding(.top)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Dashboard")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        // Profile action
                    } label: {
                        Image(systemName: "person.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }
}

// MARK: - Components

struct MonthlySpendCard: View {
    let amount: Decimal
    
    var body: some View {
        VStack(spacing: 8) {
            Text(amount as NSDecimalNumber, formatter: currencyFormatter)
                .font(.system(size: 48, weight: .bold, design: .rounded))
            
            Text("Monthly spending")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            HStack(spacing: 4) {
                Image(systemName: "arrow.up.right")
                    .font(.caption.weight(.semibold))
                Text("$12.99 vs last month")
                    .font(.caption)
            }
            .foregroundStyle(.orange)
            .padding(.top, 4)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
    }
    
    private var currencyFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)
            
            Text(value)
                .font(.system(.title, design: .rounded, weight: .bold))
            
            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

struct SectionHeader: View {
    let title: String
    var action: String? = nil
    
    var body: some View {
        HStack {
            Text(title)
                .font(.headline)
            
            Spacer()
            
            if let action {
                Button(action) {
                    // Action
                }
                .font(.subheadline)
            }
        }
        .padding(.horizontal)
    }
}

struct UpcomingRenewalRow: View {
    let subscription: Subscription
    
    var body: some View {
        HStack(spacing: 12) {
            // Icon
            Text(subscription.category.icon)
                .font(.title2)
                .frame(width: 40, height: 40)
                .background(Color(.tertiarySystemFill))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            // Info
            VStack(alignment: .leading, spacing: 2) {
                Text(subscription.name)
                    .font(.body)
                    .foregroundStyle(.primary)
                
                if let date = subscription.nextBillingDate {
                    Text(date, style: .date)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            // Amount
            Text(subscription.amount as NSDecimalNumber, formatter: currencyFormatter)
                .font(.system(.body, design: .rounded, weight: .medium))
                .foregroundStyle(.primary)
            
            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding()
    }
    
    private var currencyFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter
    }
}

#Preview {
    DashboardView()
}
