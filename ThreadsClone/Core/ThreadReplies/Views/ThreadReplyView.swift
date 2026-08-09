//
//  ThreadReplyView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 08/08/2026.
//

import FirebaseCore
import SwiftUI

struct ThreadReplyView: View {
    let thread: Thread

    @State private var viewModel = ThreadReplyViewModel()

    @Environment(\.dismiss) var dismiss
    @State private var replyText = ""

    private var currentUser: User? {
        UserService.shared.currentUser
    }

    var body: some View {
        NavigationStack {
            VStack {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(alignment: .top) {
                        VStack {
                            CircularProfileImageView(
                                user: thread.user,
                                size: .small
                            )

                            Rectangle()
                                .foregroundStyle(.gray.opacity(0.5))
                                .frame(width: 2)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Text(thread.user?.userName ?? "")
                                .fontWeight(.semibold)
                            Text(thread.caption)
                                .multilineTextAlignment(.leading)
                        }
                        .font(.footnote)

                        Spacer()
                    }

                    HStack(alignment: .top) {
                        CircularProfileImageView(
                            user: currentUser,
                            size: .small
                        )

                        VStack(alignment: .leading, spacing: 4) {
                            Text(currentUser?.userName ?? "")

                            TextField(
                                "Add your reply...",
                                text: $replyText,
                                axis: .vertical
                            )
                            .multilineTextAlignment(.leading)
                        }
                        .font(.footnote)
                    }
                }
                .padding()
                .fixedSize(horizontal: false, vertical: true)

                Spacer()
            }
            .navigationTitle("Reply")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                .sharedBackgroundVisibility(.hidden)

                ToolbarItem(placement: .topBarTrailing) {
                    Button("Post") {
                        Task {
                            try await viewModel.uploadReply(
                                replyText,
                                thread: thread
                            )
                            dismiss()
                        }
                    }
                    .fontWeight(.semibold)
                    .disabled(replyText.isEmpty)
                    .opacity(!replyText.isEmpty ? 1 : 0.5)
                }
                .sharedBackgroundVisibility(.hidden)
            }
        }
    }
}

#Preview {
    ThreadReplyView(
        thread: Thread(
            ownerUid: "",
            caption:
                "This is just a long text for a reply message to a thread This is just a long text for a reply message to a thread This is just a long text for a reply message to a thread This is just a long text for a reply message to a thread This is just a long text for a reply message to a thread This is just a long text for a reply message to a thread This is just a long text for a reply message to a thread",
            timestamp: Timestamp(),
            likes: 10,
            replyCount: 0
        )
    )
}
