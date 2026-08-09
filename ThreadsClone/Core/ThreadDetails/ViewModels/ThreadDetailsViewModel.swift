//
//  ThreadDetailsViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 09/08/2026.
//

import Foundation

@Observable
class ThreadDetailsViewModel {
    var replies = [ThreadReply]()
    
    private let thread: Thread
    
    init(thread: Thread) {
        self.thread = thread
        
        Task {
            try await fetchThreadReplies()
        }
    }
    
    private func fetchThreadReplies() async throws {
        self.replies = try await ThreadReplyService.fetchThreadReplies(forThread: thread)
        
        try await fetchUserDataforReplies()
    }
    
    private func fetchUserDataforReplies() async throws {
        for i in 0..<replies.count {
            let reply = replies[i]
            
            async let user = try await UserService.fetchUser(withUid: reply.threadReplyOwnerUid)
            self.replies[i].replyUser = try await user
        }
    }
}
