//
//  ProfileContentListViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 06/08/2026.
//

import Foundation

@Observable
@MainActor
class ProfileContentListViewModel {
    var threads = [Thread]()
    var replies = [ThreadReply]()

    let user: User

    init(user: User) {
        self.user = user

        Task { try await fetchUserThreads() }
        Task { try await fetchUserReplies() }
    }

    func fetchUserThreads() async throws {
        var threads = try await ThreadService.fetchUserThreads(uid: user.id)

        for i in 0..<threads.count {
            threads[i].user = self.user
        }

        self.threads = threads
    }

    func fetchUserReplies() async throws {
        self.replies = try await ThreadService.fetchThreadReplies(forUser: user)

        try await fetchReplyThreadData()
    }

    func fetchReplyThreadData() async throws {
        for i in 0..<replies.count {
            var thread = try await ThreadService.fetchThread(threadId: replies[i].threadId)
            thread.user = try await UserService.fetchUser(withUid: thread.ownerUid)

            replies[i].thread = thread
        }
    }
}
