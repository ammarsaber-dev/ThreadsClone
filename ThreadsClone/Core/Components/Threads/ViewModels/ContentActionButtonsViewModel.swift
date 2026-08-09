//
//  ContentActionButtonsViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 06/08/2026.
//

import Foundation

@Observable
class ContentActionButtonsViewModel {
    var thread: Thread
    
    init(thread: Thread) {
        self.thread = thread
        
        Task {
            try await checkIfUserLikedThread()
        }
    }
    
    func likeThread() async throws {
        try await ThreadService.likeThread(thread)
        self.thread.didLike = true
        self.thread.likes += 1
    }
    
    func unlikeThread() async throws {
        try await ThreadService.unlikeThread(thread)
        self.thread.didLike = false
        self.thread.likes -= 1
    }
    
    func checkIfUserLikedThread() async throws {
        let didLike = try await ThreadService.checkIfUserLikedThread(thread)
        
        // this prevents unnecessary events and only executes if thread has been liked!
        if didLike {
            self.thread.didLike = true
        }
        
//        self.thread.didLike = didLike
    }
}
