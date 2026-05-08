# Figtree iOS App

Earthy botanical local community marketplace (5–10 km radius).
Three sides: classes/services, space hire, community content.

## Design spec
Primary: `/home/claude/repo/figtree.html`
Theme tokens: `/home/claude/repo/project/theme.jsx`
Data/models: `/home/claude/repo/project/data.jsx`

## Architecture
- iOS 17+, SwiftUI, @Observable (never ObservableObject)
- MVVM: Views own their VM via @State; no @StateObject
- AppState + AppRouter injected via .environment() from FigtreeApp
- Theme: 13 ThemeTokens × 8 static constants (4 palettes × 2 modes)
- Navigation: NavigationStack per tab + .fullScreenCover for Booking/Hire/Create
- No system tab bar; custom TabBarView overlay

## Key decisions
- Booking flow: 3 steps only — Pick → Pay → Done (no tip/review step)
- Discover chips: 3 only — All · Classes · Spaces
- MemberProfile: simplified — avatar + role switcher + interests + settings
- Custom FigtreeLogo as SwiftUI Shape (not an image asset)
- SF Symbols for most icons; custom Shape for yoga/breath/sound
- .safeAreaInset(edge: .bottom) for sticky CTAs (never absolute positioning)

## Build phases
- Phase 1: Foundation — DONE (this file, project structure, theme, AppState/Router/Env)
- Phase 2: Component library (FigtreeButton, FigtreeChip, ListingCard, etc.)
- Phase 3: Mock data + service implementations
- Phase 4: Core screens (Onboarding, HomeFeed, Discover, ClassDetail, SpaceDetail)
- Phase 5: Flows (Booking, Hire, Create)
- Phase 6: Secondary screens (Calendar, Inbox, Profiles)
- Phase 7: Map + polish (MapKit, haptics, animations, persistence)
