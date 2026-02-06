# SubTrack 📊

AI-powered subscription tracker for iOS. Connect your email, find every subscription, cancel with one tap.

## Features

- 📧 **Email Scanning** — Connects to Gmail/Outlook, finds subscriptions automatically
- 🤖 **AI Detection** — Claude AI parses receipts and billing emails
- 📱 **iOS Native** — Beautiful SwiftUI interface
- 🔔 **Smart Alerts** — Notifies before renewals
- ❌ **One-Tap Cancel** — AI handles cancellation requests for you
- 💰 **Expense Tracking** — See total monthly spend at a glance

## Tech Stack

| Layer | Technology |
|-------|------------|
| iOS App | SwiftUI, Swift 5.9+ |
| Backend | Supabase (Postgres + Edge Functions) |
| Email APIs | Gmail API, Microsoft Graph |
| AI | Claude API (Anthropic) |
| Payments | RevenueCat |

## Project Structure

```
subtrack/
├── SPEC.md              # Full product specification
├── README.md            # This file
├── ios/                 # iOS app (SwiftUI)
│   └── SubTrack/
│       ├── Models/
│       ├── Views/
│       ├── Services/
│       └── ...
└── supabase/
    └── schema.sql       # Database schema
```

## Getting Started

### Prerequisites

- Xcode 15+
- iOS 17+ target
- Supabase account
- Google Cloud Console project (for Gmail API)
- Anthropic API key

### Setup

1. **Clone the repo**
   ```bash
   git clone https://github.com/dasecure/subtrack.git
   cd subtrack
   ```

2. **Set up Supabase**
   - Create new Supabase project
   - Run `supabase/schema.sql` in SQL Editor
   - Copy project URL and anon key

3. **Configure Gmail API**
   - Create project in Google Cloud Console
   - Enable Gmail API
   - Create OAuth 2.0 credentials (iOS)
   - Download `GoogleService-Info.plist`

4. **Open in Xcode**
   ```bash
   cd ios
   open SubTrack.xcodeproj
   ```

5. **Add environment variables**
   - Create `Config.xcconfig` with:
     ```
     SUPABASE_URL = your-project.supabase.co
     SUPABASE_ANON_KEY = your-anon-key
     ANTHROPIC_API_KEY = sk-ant-...
     ```

6. **Run the app**
   - Select target device/simulator
   - Press ⌘R

## Development

See [SPEC.md](SPEC.md) for full product specification including:
- Screen designs
- API flows
- AI prompts
- Database schema
- Monetization strategy

## License

MIT © DaSecure Solutions LLC
