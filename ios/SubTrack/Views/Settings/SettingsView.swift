import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var authService: AuthService
    @State private var notificationsEnabled = true
    @State private var reminderDays = 3
    
    var body: some View {
        NavigationStack {
            List {
                // Account
                Section {
                    HStack(spacing: 12) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 44))
                            .foregroundStyle(.secondary)
                        
                        VStack(alignment: .leading) {
                            Text("Vincent Ooi")
                                .font(.headline)
                            Text("vincent@example.com")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
                
                // Connected Accounts
                Section("Connected Accounts") {
                    HStack {
                        Label("Google", systemImage: "envelope.fill")
                        Spacer()
                        Text("Connected")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                    }
                    
                    Button {
                        // Add Microsoft
                    } label: {
                        Label("Add Microsoft Account", systemImage: "plus")
                    }
                }
                
                // Notifications
                Section("Notifications") {
                    Toggle("Renewal Reminders", isOn: $notificationsEnabled)
                    
                    if notificationsEnabled {
                        Stepper("Remind \(reminderDays) days before", value: $reminderDays, in: 1...14)
                    }
                    
                    Toggle("New Subscription Alerts", isOn: .constant(true))
                    Toggle("Weekly Summary", isOn: .constant(true))
                }
                
                // Subscription
                Section("Subscription") {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Free Plan")
                                .font(.headline)
                            Text("3 subscriptions tracked")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Button("Upgrade") {}
                            .buttonStyle(.bordered)
                    }
                }
                
                // Support
                Section("Support") {
                    Link(destination: URL(string: "https://subtrack.app/help")!) {
                        Label("Help Center", systemImage: "questionmark.circle")
                    }
                    
                    Link(destination: URL(string: "mailto:support@subtrack.app")!) {
                        Label("Contact Us", systemImage: "envelope")
                    }
                    
                    Link(destination: URL(string: "https://subtrack.app/privacy")!) {
                        Label("Privacy Policy", systemImage: "hand.raised")
                    }
                }
                
                // Account Actions
                Section {
                    Button(role: .destructive) {
                        authService.signOut()
                    } label: {
                        Label("Sign Out", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(AuthService())
}
