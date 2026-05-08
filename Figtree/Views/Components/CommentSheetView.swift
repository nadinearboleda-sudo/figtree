import SwiftUI

struct SeedComment: Identifiable {
    let id: String
    let authorName: String
    let authorTint: Color
    let authorInk: Color
    let text: String
    let timeAgo: String
}

struct CommentSheetView: View {
    let seeds: [SeedComment]
    let onDismiss: () -> Void
    @State private var newText: String = ""
    @State private var localReplies: [SeedComment] = []
    @FocusState private var inputFocused: Bool
    @Environment(\.theme) private var theme
    @Environment(\.layout) private var layout

    private var allComments: [SeedComment] { seeds + localReplies }

    var body: some View {
        VStack(spacing: 0) {
            // Drag handle
            RoundedRectangle(cornerRadius: 2)
                .fill(theme.line)
                .frame(width: 36, height: 4)
                .padding(.top, 8)
                .padding(.bottom, 12)

            // Header
            HStack {
                Text("Comments")
                    .font(.figtreeDisplay(18, fontPair: layout.fontPair).weight(.semibold))
                    .foregroundStyle(theme.ink)
                Spacer()
                Button(action: onDismiss) {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(theme.mute)
                        .frame(width: 32, height: 32)
                        .background(theme.surface2)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 16)

            Divider().background(theme.line)

            // Comment list
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 20) {
                    ForEach(allComments) { comment in
                        CommentRowView(comment: comment)
                    }
                }
                .padding(20)
            }

            Divider().background(theme.line)

            // Compose
            HStack(spacing: 12) {
                TextField("Add a comment…", text: $newText, axis: .vertical)
                    .font(.figtreeBody(14))
                    .foregroundStyle(theme.ink)
                    .lineLimit(1...4)
                    .focused($inputFocused)

                if !newText.isEmpty {
                    Button(action: sendComment) {
                        Image(systemName: "paperplane.fill")
                            .font(.system(size: 18))
                            .foregroundStyle(theme.accent)
                    }
                    .buttonStyle(.plain)
                    .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(theme.surface)
            .overlay(alignment: .top) {
                Rectangle().fill(theme.line).frame(height: 1)
            }
        }
        .background(theme.bg)
        .scrollDismissesKeyboard(.interactively)
        .animation(.spring(duration: 0.2), value: newText.isEmpty)
    }

    private func sendComment() {
        let reply = SeedComment(
            id: UUID().uuidString,
            authorName: "You",
            authorTint: Color(hex: "E1E5C9"),
            authorInk:  Color(hex: "2E371A"),
            text: newText,
            timeAgo: "just now"
        )
        localReplies.append(reply)
        newText = ""
        inputFocused = false
    }
}

private struct CommentRowView: View {
    let comment: SeedComment
    @Environment(\.theme) private var theme

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            AvatarView(name: comment.authorName, size: 36,
                       tint: comment.authorTint, ink: comment.authorInk)

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(comment.authorName)
                        .font(.figtreeBody(13).weight(.semibold))
                        .foregroundStyle(theme.ink)
                    Text(comment.timeAgo)
                        .font(.figtreeBody(12))
                        .foregroundStyle(theme.mute)
                }
                Text(comment.text)
                    .font(.figtreeBody(14))
                    .foregroundStyle(theme.ink)
                    .lineSpacing(2)
            }
        }
    }
}
