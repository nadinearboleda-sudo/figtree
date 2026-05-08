import SwiftUI

// MARK: - Service protocols (stubs — implementations come in Phase 3)
protocol ClassServiceProtocol: Sendable {
    func fetchClasses() async throws -> [FigtreeClass]
    func fetchClass(id: String) async throws -> FigtreeClass?
}

protocol SpaceServiceProtocol: Sendable {
    func fetchSpaces() async throws -> [Space]
    func fetchSpace(id: String) async throws -> Space?
}

protocol PostServiceProtocol: Sendable {
    func fetchFeedPosts() async throws -> [Post]
}

protocol BookingServiceProtocol: Sendable {
    func fetchMyBookings() async throws -> [Booking]
    func createBooking(classID: String, sessionID: String) async throws -> Booking
}

protocol MessagingServiceProtocol: Sendable {
    func fetchThreads() async throws -> [MessageThread]
    func fetchThread(id: String) async throws -> MessageThread?
}

// Stub model types used in protocol signatures — real definitions come in Phase 3
struct FigtreeClass: Identifiable { var id: String = "" }
struct Space: Identifiable { var id: String = "" }
struct Post: Identifiable { var id: String = "" }
struct Booking: Identifiable { var id: String = "" }
struct MessageThread: Identifiable { var id: String = "" }

// MARK: - AppEnvironment
struct AppEnvironment {
    var classService: any ClassServiceProtocol
    var spaceService: any SpaceServiceProtocol
    var postService: any PostServiceProtocol
    var bookingService: any BookingServiceProtocol
    var messagingService: any MessagingServiceProtocol

    static let mock = AppEnvironment(
        classService:    MockClassService(),
        spaceService:    MockSpaceService(),
        postService:     MockPostService(),
        bookingService:  MockBookingService(),
        messagingService: MockMessagingService()
    )
}

// MARK: - Environment key
private struct AppEnvironmentKey: EnvironmentKey {
    static let defaultValue = AppEnvironment.mock
}

extension EnvironmentValues {
    var appEnvironment: AppEnvironment {
        get { self[AppEnvironmentKey.self] }
        set { self[AppEnvironmentKey.self] = newValue }
    }
}

extension View {
    func environment(_ env: AppEnvironment) -> some View {
        self.environment(\.appEnvironment, env)
    }
}

// MARK: - Minimal mock implementations (real data in Phase 3)
struct MockClassService: ClassServiceProtocol {
    func fetchClasses() async throws -> [FigtreeClass] { [] }
    func fetchClass(id: String) async throws -> FigtreeClass? { nil }
}

struct MockSpaceService: SpaceServiceProtocol {
    func fetchSpaces() async throws -> [Space] { [] }
    func fetchSpace(id: String) async throws -> Space? { nil }
}

struct MockPostService: PostServiceProtocol {
    func fetchFeedPosts() async throws -> [Post] { [] }
}

struct MockBookingService: BookingServiceProtocol {
    func fetchMyBookings() async throws -> [Booking] { [] }
    func createBooking(classID: String, sessionID: String) async throws -> Booking { Booking() }
}

struct MockMessagingService: MessagingServiceProtocol {
    func fetchThreads() async throws -> [MessageThread] { [] }
    func fetchThread(id: String) async throws -> MessageThread? { nil }
}
