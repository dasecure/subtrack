import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var authService: AuthService
    @State private var currentPage = 0
    
    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $currentPage) {
                WelcomePage()
                    .tag(0)
                
                FeaturesPage()
                    .tag(1)
                
                ConnectEmailPage()
                    .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            
            // Page indicator and buttons
            VStack(spacing: 24) {
                HStack(spacing: 8) {
                    ForEach(0..<3) { index in
                        Circle()
                            .fill(currentPage == index ? Color.blue : Color(.tertiarySystemFill))
                            .frame(width: 8, height: 8)
                    }
                }
                
                if currentPage < 2 {
                    Button {
                        withAnimation {
                            currentPage += 1
                        }
                    } label: {
                        Text("Continue")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                } else {
                    VStack(spacing: 12) {
                        Button {
                            authService.signInWithGoogle()
                        } label: {
                            Label("Continue with Google", systemImage: "envelope.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        
                        Button {
                            authService.signInWithApple()
                        } label: {
                            Label("Continue with Apple", systemImage: "apple.logo")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                        .controlSize(.large)
                    }
                }
            }
            .padding(24)
        }
    }
}

struct WelcomePage: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "creditcard.and.123")
                .font(.system(size: 80))
                .foregroundStyle(.blue)
            
            Text("SubTrack")
                .font(.largeTitle.bold())
            
            Text("Find every subscription.\nCancel with one tap.")
                .font(.title3)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            
            Spacer()
        }
        .padding()
    }
}

struct FeaturesPage: View {
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            FeatureRow(
                icon: "envelope.open.fill",
                title: "Connect Your Email",
                description: "We scan for receipts and billing emails automatically"
            )
            
            FeatureRow(
                icon: "sparkles",
                title: "AI Detection",
                description: "Smart detection finds subscriptions you forgot about"
            )
            
            FeatureRow(
                icon: "xmark.circle.fill",
                title: "One-Tap Cancel",
                description: "AI handles cancellation requests for you"
            )
            
            Spacer()
        }
        .padding()
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title)
                .foregroundStyle(.blue)
                .frame(width: 44)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                
                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
        }
    }
}

struct ConnectEmailPage: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "envelope.badge.shield.half.filled.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)
            
            Text("Connect Your Email")
                .font(.title.bold())
            
            Text("We only read receipts and billing emails.\nNever personal messages.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    OnboardingView()
        .environmentObject(AuthService())
}
