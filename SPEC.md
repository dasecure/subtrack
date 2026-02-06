# SubTrack — AI Subscription Tracker
## Product Specification

---

# 📋 Overview

**SubTrack** is an AI-powered subscription and expense tracker that connects to your email, automatically detects subscriptions and purchases, and can take actions on your behalf (cancellations, refunds, negotiations).

**Platform:** iOS (SwiftUI)
**Backend:** Supabase + Edge Functions
**AI:** Claude API for email parsing and action execution

---

# 🎯 Core Value Proposition

> "Connect your email. We find every subscription you're paying for — even the ones you forgot. Then we help you cancel the ones you don't need."

**The Problem:**
- Average American has 12+ subscriptions, pays $200+/month
- Many are forgotten or unused
- Cancellation is intentionally difficult
- No single view of all recurring expenses

**The Solution:**
- One-tap email connection
- AI scans for subscriptions automatically
- Dashboard shows all recurring expenses
- One-tap cancellation requests (AI handles it)

---

# 👤 User Journey

```
┌─────────────────────────────────────────────────────────────────┐
│                         ONBOARDING                               │
├─────────────────────────────────────────────────────────────────┤
│  Download App → Sign Up → Connect Email (OAuth)                  │
│       ↓                                                          │
│  AI Scans Inbox (receipts, confirmations, billing emails)        │
│       ↓                                                          │
│  "We found 14 subscriptions totaling $187/month"                 │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│                         DAILY USE                                │
├─────────────────────────────────────────────────────────────────┤
│  Dashboard: All subscriptions, next billing dates, total spend  │
│       ↓                                                          │
│  New subscription detected? → Push notification                  │
│       ↓                                                          │
│  Tap subscription → See details, usage, cancel option            │
└─────────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────────┐
│                       AI ACTIONS                                 │
├─────────────────────────────────────────────────────────────────┤
│  User: "Cancel my Hulu subscription"                             │
│       ↓                                                          │
│  AI: Finds cancellation method, drafts email or navigates site  │
│       ↓                                                          │
│  AI: "I've submitted your cancellation request. Confirmation     │
│       email should arrive within 24 hours."                      │
└─────────────────────────────────────────────────────────────────┘
```

---

# 📱 App Screens

## 1. Onboarding

### Screen 1.1: Welcome
```
┌─────────────────────────────────────────┐
│                                         │
│            [SubTrack Logo]              │
│                                         │
│     Track every subscription.           │
│     Cancel with one tap.                │
│                                         │
│     ┌─────────────────────────────┐     │
│     │      Get Started            │     │
│     └─────────────────────────────┘     │
│                                         │
│          Already have account?          │
│              Sign In                    │
│                                         │
└─────────────────────────────────────────┘
```

### Screen 1.2: Connect Email
```
┌─────────────────────────────────────────┐
│                                         │
│     Connect your email to find          │
│     subscriptions automatically         │
│                                         │
│     ┌─────────────────────────────┐     │
│     │  [G] Continue with Google   │     │
│     └─────────────────────────────┘     │
│                                         │
│     ┌─────────────────────────────┐     │
│     │  [M] Continue with Microsoft│     │
│     └─────────────────────────────┘     │
│                                         │
│     ┌─────────────────────────────┐     │
│     │  [✉] Connect Other Email    │     │
│     └─────────────────────────────┘     │
│                                         │
│     🔒 We only read receipts and        │
│        billing emails. Never personal   │
│        messages.                        │
│                                         │
└─────────────────────────────────────────┘
```

### Screen 1.3: Scanning
```
┌─────────────────────────────────────────┐
│                                         │
│         🔍 Scanning your inbox...       │
│                                         │
│         ████████████░░░░░░  67%         │
│                                         │
│         Found so far:                   │
│         • Netflix - $15.99/mo           │
│         • Spotify - $10.99/mo           │
│         • Adobe CC - $54.99/mo          │
│         • ... scanning                  │
│                                         │
│         Checking 2,847 emails           │
│                                         │
└─────────────────────────────────────────┘
```

### Screen 1.4: Scan Complete
```
┌─────────────────────────────────────────┐
│                                         │
│              🎉 Done!                   │
│                                         │
│     We found 14 subscriptions           │
│                                         │
│     ┌─────────────────────────────┐     │
│     │    $187.43 / month          │     │
│     │    $2,249.16 / year         │     │
│     └─────────────────────────────┘     │
│                                         │
│     💡 3 subscriptions look unused      │
│        (no activity in 60+ days)        │
│                                         │
│     ┌─────────────────────────────┐     │
│     │      View My Subscriptions  │     │
│     └─────────────────────────────┘     │
│                                         │
└─────────────────────────────────────────┘
```

---

## 2. Dashboard

### Screen 2.1: Home Dashboard
```
┌─────────────────────────────────────────┐
│  SubTrack              [Profile] [Bell] │
├─────────────────────────────────────────┤
│                                         │
│  Monthly Spending                       │
│  ┌─────────────────────────────────┐    │
│  │         $187.43                 │    │
│  │    ▲ $12.99 from last month     │    │
│  └─────────────────────────────────┘    │
│                                         │
│  Upcoming Renewals                      │
│  ┌─────────────────────────────────┐    │
│  │ 🔴 Netflix      Feb 8   $15.99  │    │
│  │ 🟡 Spotify      Feb 12  $10.99  │    │
│  │ 🟢 iCloud       Feb 28  $2.99   │    │
│  │                    See all →    │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ⚠️ Unused Subscriptions (3)            │
│  ┌─────────────────────────────────┐    │
│  │ Hulu - No activity 67 days      │    │
│  │ NYT - No activity 120 days      │    │
│  │ Headspace - No activity 45 days │    │
│  │              Review & Cancel →  │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│  [Home]  [Subscriptions]  [AI]  [More]  │
└─────────────────────────────────────────┘
```

---

## 3. Subscriptions List

### Screen 3.1: All Subscriptions
```
┌─────────────────────────────────────────┐
│  ← Back         Subscriptions           │
├─────────────────────────────────────────┤
│  [All] [Active] [Cancelled] [+ Add]     │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ [Netflix Logo]                  │    │
│  │ Netflix           $15.99/mo     │    │
│  │ Entertainment     Renews Feb 8  │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ [Spotify Logo]                  │    │
│  │ Spotify           $10.99/mo     │    │
│  │ Music             Renews Feb 12 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ [Adobe Logo]                    │    │
│  │ Adobe Creative    $54.99/mo     │    │
│  │ Software          Renews Feb 15 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ [Gym Logo]                      │    │
│  │ Planet Fitness    $24.99/mo     │    │
│  │ Fitness           Renews Feb 1  │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

## 4. Subscription Detail

### Screen 4.1: Subscription Details
```
┌─────────────────────────────────────────┐
│  ← Back                    [•••]        │
├─────────────────────────────────────────┤
│                                         │
│         [Netflix Logo]                  │
│           Netflix                       │
│        Entertainment                    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  $15.99 / month                 │    │
│  │  Next billing: Feb 8, 2026      │    │
│  │  Payment: Visa •••• 4242        │    │
│  └─────────────────────────────────┘    │
│                                         │
│  Spending History                       │
│  ┌─────────────────────────────────┐    │
│  │  Jan 8   $15.99                 │    │
│  │  Dec 8   $15.99                 │    │
│  │  Nov 8   $15.99                 │    │
│  │  Total: $191.88 (12 months)     │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  🤖 Cancel with AI Assistant    │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  💰 Request Refund              │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  🔔 Remind Before Renewal       │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

## 5. AI Assistant

### Screen 5.1: AI Chat
```
┌─────────────────────────────────────────┐
│  ← Back          AI Assistant           │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🤖 Hi! I can help you manage    │    │
│  │    your subscriptions. Try:     │    │
│  │                                  │    │
│  │    • "Cancel my Hulu"           │    │
│  │    • "Get a refund from Adobe"  │    │
│  │    • "Negotiate my gym rate"    │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 👤 Cancel my New York Times     │    │
│  │    subscription                  │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🤖 I found your NYT subscription│    │
│  │    ($17/month). I can:          │    │
│  │                                  │    │
│  │    1. Send cancellation email   │    │
│  │    2. Call their support line   │    │
│  │    3. Navigate their website    │    │
│  │                                  │    │
│  │    Which would you prefer?      │    │
│  └─────────────────────────────────┘    │
│                                         │
│  [1. Email]  [2. Call]  [3. Website]    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ Type a message...          [→]  │    │
│  └─────────────────────────────────┘    │
└─────────────────────────────────────────┘
```

### Screen 5.2: AI Taking Action
```
┌─────────────────────────────────────────┐
│  ← Back          AI Assistant           │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 👤 Send cancellation email      │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ 🤖 I've drafted a cancellation  │    │
│  │    email. Review it below:      │    │
│  │                                  │    │
│  │ ─────────────────────────────── │    │
│  │ To: help@nytimes.com            │    │
│  │ Subject: Cancellation Request   │    │
│  │                                  │    │
│  │ Dear NYT Support,               │    │
│  │                                  │    │
│  │ I am writing to cancel my       │    │
│  │ digital subscription effective  │    │
│  │ immediately. My account email   │    │
│  │ is vincent@example.com.         │    │
│  │                                  │    │
│  │ Please confirm cancellation     │    │
│  │ and ensure no further charges.  │    │
│  │                                  │    │
│  │ Thank you,                      │    │
│  │ Vincent                         │    │
│  │ ─────────────────────────────── │    │
│  │                                  │    │
│  │    [Edit]  [Send Now]           │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

## 6. Add Manual Subscription

### Screen 6.1: Add Subscription
```
┌─────────────────────────────────────────┐
│  ← Cancel      Add Subscription         │
├─────────────────────────────────────────┤
│                                         │
│  Service Name                           │
│  ┌─────────────────────────────────┐    │
│  │ Gym Membership                  │    │
│  └─────────────────────────────────┘    │
│                                         │
│  Amount                                 │
│  ┌─────────────────────────────────┐    │
│  │ $29.99                          │    │
│  └─────────────────────────────────┘    │
│                                         │
│  Billing Cycle                          │
│  [Monthly ▼]                            │
│                                         │
│  Next Billing Date                      │
│  ┌─────────────────────────────────┐    │
│  │ Feb 15, 2026                    │    │
│  └─────────────────────────────────┘    │
│                                         │
│  Category                               │
│  [Fitness ▼]                            │
│                                         │
│  Notes (optional)                       │
│  ┌─────────────────────────────────┐    │
│  │ Annual contract ends July 2026  │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │           Save                  │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

# 🔧 Technical Architecture

## Stack

| Layer | Technology |
|-------|------------|
| **iOS App** | SwiftUI, Swift 5.9+ |
| **Backend** | Supabase (Postgres + Auth + Edge Functions) |
| **Email Parsing** | Gmail API, Microsoft Graph API |
| **AI** | Claude API (Anthropic) |
| **Push Notifications** | APNs via Supabase |
| **Payments** | RevenueCat (subscriptions) |

## Data Flow

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   iOS App   │────▶│  Supabase   │────▶│  Claude AI  │
│  (SwiftUI)  │◀────│  Backend    │◀────│   (Parse)   │
└─────────────┘     └─────────────┘     └─────────────┘
       │                   │
       │                   ▼
       │            ┌─────────────┐
       │            │ Gmail API   │
       │            │ MS Graph    │
       │            └─────────────┘
       │
       ▼
┌─────────────┐
│  RevenueCat │
│ (Payments)  │
└─────────────┘
```

## Database Schema

```sql
-- Users
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email TEXT UNIQUE NOT NULL,
  name TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Connected email accounts
CREATE TABLE email_connections (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  provider TEXT NOT NULL, -- 'google', 'microsoft', 'imap'
  email TEXT NOT NULL,
  access_token TEXT, -- encrypted
  refresh_token TEXT, -- encrypted
  last_sync TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Detected subscriptions
CREATE TABLE subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  name TEXT NOT NULL,
  logo_url TEXT,
  amount DECIMAL(10,2),
  currency TEXT DEFAULT 'USD',
  billing_cycle TEXT, -- 'monthly', 'yearly', 'weekly'
  next_billing_date DATE,
  category TEXT,
  status TEXT DEFAULT 'active', -- 'active', 'cancelled', 'paused'
  detected_from TEXT, -- 'email', 'manual'
  last_activity TIMESTAMPTZ,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Payment history
CREATE TABLE payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  subscription_id UUID REFERENCES subscriptions(id),
  amount DECIMAL(10,2),
  currency TEXT DEFAULT 'USD',
  paid_at TIMESTAMPTZ,
  email_id TEXT, -- reference to parsed email
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- AI action logs
CREATE TABLE ai_actions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  subscription_id UUID REFERENCES subscriptions(id),
  action_type TEXT, -- 'cancel', 'refund', 'negotiate'
  status TEXT, -- 'pending', 'in_progress', 'completed', 'failed'
  details JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  completed_at TIMESTAMPTZ
);

-- Scanned emails (for deduplication)
CREATE TABLE scanned_emails (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email_connection_id UUID REFERENCES email_connections(id),
  email_message_id TEXT UNIQUE,
  scanned_at TIMESTAMPTZ DEFAULT NOW()
);
```

## Email Parsing Flow

```
1. User connects Gmail via OAuth
2. App requests read-only access to emails
3. Edge Function queries emails with keywords:
   - "subscription", "receipt", "invoice", "billing"
   - "your payment", "renewal", "charged"
   - From known subscription domains
4. Claude AI parses each email:
   - Extract: company name, amount, date, billing cycle
   - Confidence score
5. Group by company, deduplicate
6. Store in subscriptions table
7. Sync incrementally (only new emails)
```

## AI Prompt for Email Parsing

```
You are parsing an email to extract subscription/purchase information.

Extract the following if present:
- Company/Service name
- Amount charged (with currency)
- Billing cycle (monthly/yearly/one-time)
- Date of charge
- Next billing date (if mentioned)

Email content:
{email_body}

Respond in JSON:
{
  "is_subscription": true/false,
  "company": "string",
  "amount": number,
  "currency": "USD",
  "billing_cycle": "monthly|yearly|weekly|one-time",
  "charge_date": "YYYY-MM-DD",
  "next_billing_date": "YYYY-MM-DD or null",
  "confidence": 0.0-1.0
}
```

---

# 💰 Monetization

## Pricing Tiers

| Tier | Price | Features |
|------|-------|----------|
| **Free** | $0 | 3 subscriptions tracked, view only |
| **Pro** | $4.99/mo | Unlimited tracking, AI cancellation (5/mo) |
| **Pro+** | $9.99/mo | Unlimited everything, priority AI, refund requests |

## Revenue Model

- **Subscription**: Primary revenue via Pro/Pro+ tiers
- **Affiliate**: Partner with budget apps, credit cards (optional)
- **B2B**: White-label for banks/fintechs (future)

---

# 🚀 MVP Scope

## Phase 1: Core (4-6 weeks)

- [ ] SwiftUI app shell with navigation
- [ ] Supabase auth (email + Apple Sign-In)
- [ ] Google OAuth for Gmail access
- [ ] Email scanning Edge Function
- [ ] Claude AI email parsing
- [ ] Subscriptions list view
- [ ] Subscription detail view
- [ ] Manual subscription add
- [ ] Basic dashboard with totals

## Phase 2: AI Actions (2-3 weeks)

- [ ] AI chat interface
- [ ] Cancellation email drafting
- [ ] Send email on user's behalf (with approval)
- [ ] Action history/status tracking

## Phase 3: Polish (2 weeks)

- [ ] Push notifications for renewals
- [ ] RevenueCat subscription integration
- [ ] Onboarding flow
- [ ] Settings & account management
- [ ] Microsoft email support

---

# 📁 Project Structure

```
SubTrack/
├── SubTrack.xcodeproj
├── SubTrack/
│   ├── App/
│   │   ├── SubTrackApp.swift
│   │   └── ContentView.swift
│   ├── Models/
│   │   ├── User.swift
│   │   ├── Subscription.swift
│   │   ├── Payment.swift
│   │   └── EmailConnection.swift
│   ├── Views/
│   │   ├── Onboarding/
│   │   │   ├── WelcomeView.swift
│   │   │   ├── ConnectEmailView.swift
│   │   │   └── ScanningView.swift
│   │   ├── Dashboard/
│   │   │   ├── DashboardView.swift
│   │   │   └── SpendingCard.swift
│   │   ├── Subscriptions/
│   │   │   ├── SubscriptionListView.swift
│   │   │   ├── SubscriptionDetailView.swift
│   │   │   ├── SubscriptionRow.swift
│   │   │   └── AddSubscriptionView.swift
│   │   ├── AI/
│   │   │   ├── AIAssistantView.swift
│   │   │   ├── ChatBubble.swift
│   │   │   └── ActionConfirmView.swift
│   │   └── Settings/
│   │       ├── SettingsView.swift
│   │       └── AccountView.swift
│   ├── Services/
│   │   ├── SupabaseService.swift
│   │   ├── AuthService.swift
│   │   ├── EmailService.swift
│   │   ├── AIService.swift
│   │   └── NotificationService.swift
│   ├── Utilities/
│   │   ├── Extensions.swift
│   │   └── Constants.swift
│   └── Resources/
│       ├── Assets.xcassets
│       └── Info.plist
└── SubTrackTests/
```

---

# 🔐 Privacy & Security

## Data Handling

- **Email access**: Read-only, only billing/receipt emails
- **Token storage**: Encrypted in Keychain
- **Data storage**: Supabase with RLS policies
- **Email content**: Parsed by AI, not stored verbatim
- **PII**: Minimal collection, user controls deletion

## Required Privacy Disclosures

- Email access purpose (subscription detection)
- Data retention policy
- Third-party sharing (AI provider)
- User data export/deletion

---

# 🏁 Next Steps

1. **Create Xcode project** with SwiftUI template
2. **Set up Supabase** project with schema
3. **Implement Google OAuth** for Gmail
4. **Build email parsing** Edge Function
5. **Create basic UI** (dashboard, list, detail)
6. **Integrate Claude AI** for parsing
7. **Test end-to-end** flow
8. **Add AI actions** (cancellation)
9. **Implement payments** (RevenueCat)
10. **App Store submission**

---

*Product: SubTrack*
*Company: DaSecure Solutions LLC*
*Created: 2026-02-06*
