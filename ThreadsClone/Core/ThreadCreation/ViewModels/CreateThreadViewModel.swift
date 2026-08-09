//
//  CreateThreadViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 06/08/2026.
//

import FirebaseAuth
import FirebaseCore
import Foundation

@Observable
@MainActor
class CreateThreadViewModel {
    func uploadThread(withContent caption: String) async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let thread = Thread(
            ownerUid: uid,
            caption: caption,
            timestamp: Timestamp(),
            likes: 0,
            replyCount: 0
        )

        try await ThreadService.uploadThread(thread)
    }
}
