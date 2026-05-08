import SwiftUI
import Observation

// MARK: - Tab
enum AppTab: Int, CaseIterable {
    case home, discover, create, calendar, profile
}

// MARK: - Per-tab route enums
enum HomeRoute: Hashable {
    case classDetail(id: String)
    case spaceDetail(id: String)
    case practitioner(id: String)
}

enum DiscoverRoute: Hashable {
    case classDetail(id: String)
    case spaceDetail(id: String)
}

enum CalendarRoute: Hashable {
    case classDetail(id: String)
}

enum ProfileRoute: Hashable {
    case classDetail(id: String)
    case spaceDetail(id: String)
}

enum InboxRoute: Hashable {
    case thread(id: String)
}

// MARK: - Full-screen flows
enum FullScreenRoute: Identifiable {
    case booking(classID: String, sessionID: String?)
    case hire(spaceID: String, day: String?, slot: String?)
    case create
    case inbox

    var id: String {
        switch self {
        case .booking(let cid, _): return "booking-\(cid)"
        case .hire(let sid, _, _): return "hire-\(sid)"
        case .create:              return "create"
        case .inbox:               return "inbox"
        }
    }
}

// MARK: - AppRouter
@Observable final class AppRouter {
    var selectedTab: AppTab = .home

    var homePath: [HomeRoute] = []
    var discoverPath: [DiscoverRoute] = []
    var calendarPath: [CalendarRoute] = []
    var profilePath: [ProfileRoute] = []
    var inboxPath: [InboxRoute] = []  // used inside inbox fullScreenCover

    var fullScreenRoute: FullScreenRoute? = nil
    var commentPostID: String? = nil

    // Convenience navigation helpers
    func openClass(id: String, from tab: AppTab) {
        switch tab {
        case .home:     homePath.append(.classDetail(id: id))
        case .discover: discoverPath.append(.classDetail(id: id))
        case .calendar: calendarPath.append(.classDetail(id: id))
        default:        homePath.append(.classDetail(id: id))
        }
    }

    func openSpace(id: String, from tab: AppTab) {
        switch tab {
        case .home:     homePath.append(.spaceDetail(id: id))
        case .discover: discoverPath.append(.spaceDetail(id: id))
        case .profile:  profilePath.append(.spaceDetail(id: id))
        default:        homePath.append(.spaceDetail(id: id))
        }
    }

    func openBooking(classID: String, sessionID: String? = nil) {
        fullScreenRoute = .booking(classID: classID, sessionID: sessionID)
    }

    func openHire(spaceID: String, day: String? = nil, slot: String? = nil) {
        fullScreenRoute = .hire(spaceID: spaceID, day: day, slot: slot)
    }

    func openCreate() {
        fullScreenRoute = .create
    }

    func openInbox() {
        fullScreenRoute = .inbox
    }

    func dismissFullScreen() {
        fullScreenRoute = nil
        inboxPath = []
    }
}
