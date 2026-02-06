# SubTrack Design System
## Apple Human Interface Guidelines Compliance

---

# 🎨 Design Principles

Following [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/):

1. **Clarity** — Text is legible, icons precise, focus on essential features
2. **Deference** — UI helps users understand content, never competes with it
3. **Depth** — Visual layers and motion convey hierarchy and context

---

# 📱 iOS Design Patterns

## Navigation

| Pattern | Usage |
|---------|-------|
| **TabView** | Main app navigation (Dashboard, Subscriptions, AI, Settings) |
| **NavigationStack** | Hierarchical drill-down within each tab |
| **Sheet** | Modal actions (Add subscription, AI draft review) |
| **Confirmation Dialog** | Destructive actions (Cancel subscription) |

## Layout

```swift
// Standard content margins
.padding(.horizontal, 16)

// Standard list insets
.listStyle(.insetGrouped)

// Safe area respect
.safeAreaInset(edge: .bottom)
```

---

# 🎨 Color Palette

Using SF Symbols and semantic colors for automatic light/dark mode support:

```swift
// Primary brand color
static let accent = Color.blue // or custom brand color

// Semantic colors (auto light/dark)
Color.primary          // Text
Color.secondary        // Secondary text
Color.tertiaryLabel    // Tertiary text

// Backgrounds
Color(.systemBackground)
Color(.secondarySystemBackground)
Color(.tertiarySystemBackground)

// Grouped backgrounds
Color(.systemGroupedBackground)
Color(.secondarySystemGroupedBackground)

// Status colors
Color.green   // Active, success
Color.orange  // Warning, pending
Color.red     // Error, overdue, cancel
Color.blue    // Info, action
```

---

# 📝 Typography

Using Dynamic Type for accessibility:

```swift
// Headlines
.font(.largeTitle)      // 34pt - Main screen titles
.font(.title)           // 28pt - Section headers
.font(.title2)          // 22pt - Card titles
.font(.title3)          // 20pt - Subsection headers

// Body
.font(.headline)        // 17pt semibold - List item titles
.font(.body)            // 17pt - Primary content
.font(.callout)         // 16pt - Secondary content
.font(.subheadline)     // 15pt - Tertiary content
.font(.footnote)        // 13pt - Captions
.font(.caption)         // 12pt - Fine print
.font(.caption2)        // 11pt - Smallest text

// Monospace (for amounts)
.font(.system(.title2, design: .rounded, weight: .bold))
```

---

# 🧩 Component Library

## Cards

```swift
struct SubscriptionCard: View {
    let subscription: Subscription
    
    var body: some View {
        HStack(spacing: 12) {
            // Logo
            AsyncImage(url: subscription.logoURL) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(.tertiarySystemFill))
            }
            .frame(width: 44, height: 44)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            
            // Info
            VStack(alignment: .leading, spacing: 2) {
                Text(subscription.name)
                    .font(.headline)
                Text(subscription.category)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            // Amount
            VStack(alignment: .trailing, spacing: 2) {
                Text(subscription.amount, format: .currency(code: "USD"))
                    .font(.system(.headline, design: .rounded))
                Text(subscription.billingCycle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
```

## Stat Cards

```swift
struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String?
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(color)
                Spacer()
            }
            
            Text(value)
                .font(.system(.title, design: .rounded, weight: .bold))
            
            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            if let subtitle {
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
```

## Buttons

```swift
// Primary action
Button("Get Started") { }
    .buttonStyle(.borderedProminent)
    .controlSize(.large)

// Secondary action
Button("Learn More") { }
    .buttonStyle(.bordered)

// Destructive action
Button("Cancel Subscription", role: .destructive) { }

// List row action
Button { } label: {
    Label("Cancel with AI", systemImage: "sparkles")
}
.tint(.purple)
```

## Lists

```swift
List {
    Section {
        ForEach(subscriptions) { sub in
            SubscriptionRow(subscription: sub)
        }
    } header: {
        Text("Active Subscriptions")
    } footer: {
        Text("Tap a subscription to view details or cancel.")
    }
}
.listStyle(.insetGrouped)
```

---

# 📐 Spacing System

```swift
// Standard spacing scale
4   // Minimal
8   // Compact
12  // Related elements
16  // Standard (default padding)
20  // Sections
24  // Large sections
32  // Major sections
```

---

# 🖼️ Icons

Using SF Symbols exclusively:

| Usage | Symbol |
|-------|--------|
| Dashboard | `house.fill` |
| Subscriptions | `creditcard.fill` |
| AI Assistant | `sparkles` |
| Settings | `gearshape.fill` |
| Add | `plus` |
| Cancel | `xmark.circle.fill` |
| Active | `checkmark.circle.fill` |
| Warning | `exclamationmark.triangle.fill` |
| Money | `dollarsign.circle.fill` |
| Calendar | `calendar` |
| Notification | `bell.fill` |
| Email | `envelope.fill` |
| Search | `magnifyingglass` |
| Filter | `line.3.horizontal.decrease` |
| More | `ellipsis` |

---

# 🌗 Dark Mode

All colors use semantic system colors for automatic dark mode:

```swift
// ✅ Do this
Color(.systemBackground)
Color(.label)
Color(.secondaryLabel)

// ❌ Don't do this
Color.white
Color.black
Color(red: 0.2, green: 0.2, blue: 0.2)
```

---

# ♿ Accessibility

```swift
// Dynamic Type support
.font(.body) // Always use semantic fonts

// VoiceOver labels
.accessibilityLabel("Netflix subscription, $15.99 per month")
.accessibilityHint("Double tap to view details")

// Reduce Motion
@Environment(\.accessibilityReduceMotion) var reduceMotion

// Bold Text
@Environment(\.legibilityWeight) var legibilityWeight

// Minimum touch target
.frame(minWidth: 44, minHeight: 44)
```

---

# 📱 Screen Designs (HIG Compliant)

## Dashboard

```
┌─────────────────────────────────────────┐
│ ◀ Dashboard                    [Avatar] │  ← Navigation bar
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  $187.43                        │    │  ← Large title
│  │  Monthly spending               │    │
│  │  ▲ $12.99 vs last month         │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌───────────┐  ┌───────────┐          │  ← Grid of stat cards
│  │ 📊 14     │  │ ⚠️ 3      │          │
│  │ Active    │  │ Unused    │          │
│  └───────────┘  └───────────┘          │
│                                         │
│  Upcoming Renewals                      │  ← Section header
│  ┌─────────────────────────────────┐    │
│  │ [🎬] Netflix      Feb 8  $15.99 │    │  ← Inset grouped list
│  │ [🎵] Spotify      Feb 12 $10.99 │    │
│  │ [☁️] iCloud       Feb 28 $2.99  │    │
│  │                       See all → │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━    │
│  [🏠]      [💳]      [✨]      [⚙️]    │  ← Tab bar
│  Home   Subscriptions  AI    Settings   │
└─────────────────────────────────────────┘
```

## Subscription Detail

```
┌─────────────────────────────────────────┐
│ ◀ Subscriptions              [•••]      │
├─────────────────────────────────────────┤
│                                         │
│            ┌─────────┐                  │
│            │ [Logo]  │                  │
│            └─────────┘                  │
│              Netflix                    │
│          Entertainment                  │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │                                 │    │
│  │  $15.99 / month                 │    │  ← Prominent pricing
│  │                                 │    │
│  └─────────────────────────────────┘    │
│                                         │
│  Details                                │
│  ┌─────────────────────────────────┐    │
│  │ Next billing      Feb 8, 2026   │    │  ← Inset grouped list
│  │ Payment method    Visa ••4242   │    │
│  │ Member since      Mar 2023      │    │
│  │ Total spent       $478.53       │    │
│  └─────────────────────────────────┘    │
│                                         │
│  Actions                                │
│  ┌─────────────────────────────────┐    │
│  │ ✨ Cancel with AI               │→   │
│  │ 💰 Request Refund               │→   │
│  │ 🔔 Remind Before Renewal        │→   │
│  └─────────────────────────────────┘    │
│                                         │
│  Payment History                        │
│  ┌─────────────────────────────────┐    │
│  │ Jan 8, 2026         $15.99      │    │
│  │ Dec 8, 2025         $15.99      │    │
│  │ Nov 8, 2025         $15.99      │    │
│  └─────────────────────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

## AI Assistant

```
┌─────────────────────────────────────────┐
│ ◀ AI Assistant                          │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ ✨ Hi! I can help you:          │    │  ← System message bubble
│  │                                 │    │
│  │  • Cancel subscriptions         │    │
│  │  • Request refunds              │    │
│  │  • Negotiate better rates       │    │
│  └─────────────────────────────────┘    │
│                                         │
│                 ┌──────────────────┐    │
│                 │ Cancel my Hulu   │    │  ← User message (right)
│                 └──────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ I found your Hulu subscription  │    │  ← AI response (left)
│  │ ($17.99/mo).                    │    │
│  │                                 │    │
│  │ I can send a cancellation       │    │
│  │ email on your behalf.           │    │
│  │                                 │    │
│  │ ┌─────────┐ ┌─────────────┐     │    │
│  │ │ Review  │ │ Send Now    │     │    │  ← Inline actions
│  │ └─────────┘ └─────────────┘     │    │
│  └─────────────────────────────────┘    │
│                                         │
│                                         │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │ Message...                  [→] │    │  ← Text input
│  └─────────────────────────────────┘    │
└─────────────────────────────────────────┘
```

---

# 🎬 Animations

Following Apple's motion guidelines:

```swift
// Standard spring animation
.animation(.spring(response: 0.3, dampingFraction: 0.7), value: state)

// Interactive spring
.animation(.interactiveSpring(), value: dragOffset)

// Eased transitions
.transition(.opacity.combined(with: .scale(scale: 0.95)))

// Respect Reduce Motion
withAnimation(reduceMotion ? nil : .spring()) {
    // animation
}
```

---

# ✅ HIG Checklist

- [ ] Uses SF Symbols exclusively
- [ ] Semantic colors for dark mode
- [ ] Dynamic Type support
- [ ] Minimum 44pt touch targets
- [ ] Inset grouped list style
- [ ] Tab bar with 4-5 items max
- [ ] Navigation bar with large titles
- [ ] Sheets for modal content
- [ ] Confirmation dialogs for destructive actions
- [ ] Haptic feedback for interactions
- [ ] VoiceOver labels on all elements
- [ ] Respects Reduce Motion preference
- [ ] Safe area insets respected
- [ ] Pull-to-refresh where applicable
- [ ] Swipe actions in lists

---

*Design System v1.0*
*SubTrack — DaSecure Solutions LLC*
