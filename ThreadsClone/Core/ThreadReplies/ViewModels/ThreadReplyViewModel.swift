//
//  ThreadReplyViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 08/08/2026.
//

import FirebaseAuth
import FirebaseCore
import Foundation

@Observable
class ThreadReplyViewModel {

    func uploadReply(_ replyText: String, thread: Thread) async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }

        let reply = ThreadReply(
            threadId: thread.id,
            replyText: replyText,
            threadReplyOwnerUid: uid,
            threadOwnerUid: thread.ownerUid,
            timestamp: Timestamp()
        )
        
        print("Uploading Reply...")
        
        try await ThreadReplyService.uploadThreadReply(
            reply,
            toThread: thread
        )
        
        print("Uploaded Reply")
    }
}
