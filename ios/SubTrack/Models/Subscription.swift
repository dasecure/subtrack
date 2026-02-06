import Foundation

struct Subscription: Identifiable, Codable {
    let id: UUID
    var name: String
    var logoURL: URL?
    var amount: Decimal
    var currency: String
    var billingCycle: BillingCycle
    var nextBillingDate: Date?
    var category: Category
    var status: Status
    var lastActivity: Date?
    var notes: String?
    
    enum BillingCycle: String, Codable, CaseIterable {
        case weekly, monthly, quarterly, yearly
        
        var displayName: String {
            switch self {
            case .weekly: return "week"
            case .monthly: return "month"
            case .quarterly: return "quarter"
            case .yearly: return "year"
            }
        }
        
        var shortName: String {
            switch self {
            case .weekly: return "/wk"
            case .monthly: return "/mo"
            case .quarterly: return "/qtr"
            case .yearly: return "/yr"
            }
        }
    }
    
    enum Status: String, Codable {
        case active, cancelled, paused, expired
        
        var color: String {
            switch self {
            case .active: return "green"
            case .cancelled: return "red"
            case .paused: return "orange"
            case .expired: return "gray"
            }
        }
    }
    
    enum Category: String, Codable, CaseIterable {
        case entertainment = "Entertainment"
        case music = "Music"
        case software = "Software"
        case cloudStorage = "Cloud Storage"
        case news = "News"
        case fitness = "Fitness"
        case food = "Food & Delivery"
        case gaming = "Gaming"
        case productivity = "Productivity"
        case education = "Education"
        case finance = "Finance"
        case shopping = "Shopping"
        case health = "Health"
        case other = "Other"
        
        var icon: String {
            switch self {
            case .entertainment: return "🎬"
            case .music: return "🎵"
            case .software: return "💻"
            case .cloudStorage: return "☁️"
            case .news: return "📰"
            case .fitness: return "💪"
            case .food: return "🍕"
            case .gaming: return "🎮"
            case .productivity: return "📊"
            case .education: return "📚"
            case .finance: return "💳"
            case .shopping: return "🛒"
            case .health: return "❤️"
            case .other: return "📦"
            }
        }
    }
    
    var monthlyAmount: Decimal {
        switch billingCycle {
        case .weekly: return amount * 4.33
        case .monthly: return amount
        case .quarterly: return amount / 3
        case .yearly: return amount / 12
        }
    }
}

// Sample data for previews
extension Subscription {
    static let samples: [Subscription] = [
        Subscription(
            id: UUID(),
            name: "Netflix",
            logoURL: nil,
            amount: 15.99,
            currency: "USD",
            billingCycle: .monthly,
            nextBillingDate: Date().addingTimeInterval(86400 * 3),
            category: .entertainment,
            status: .active
        ),
        Subscription(
            id: UUID(),
            name: "Spotify",
            logoURL: nil,
            amount: 10.99,
            currency: "USD",
            billingCycle: .monthly,
            nextBillingDate: Date().addingTimeInterval(86400 * 7),
            category: .music,
            status: .active
        ),
        Subscription(
            id: UUID(),
            name: "Adobe Creative Cloud",
            logoURL: nil,
            amount: 54.99,
            currency: "USD",
            billingCycle: .monthly,
            nextBillingDate: Date().addingTimeInterval(86400 * 10),
            category: .software,
            status: .active
        ),
        Subscription(
            id: UUID(),
            name: "iCloud+",
            logoURL: nil,
            amount: 2.99,
            currency: "USD",
            billingCycle: .monthly,
            nextBillingDate: Date().addingTimeInterval(86400 * 23),
            category: .cloudStorage,
            status: .active
        )
    ]
}
