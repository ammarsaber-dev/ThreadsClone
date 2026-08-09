//
//  ThreadReply.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 08/08/2026.
//

import Foundation
import FirebaseFirestore

struct ThreadReply: Identifiable, Codable {
    @DocumentID var replyId: String?
    let threadId: String
    let replyText: String
    let threadReplyOwnerUid: String
    let threadOwnerUid: String
    let timestamp: Timestamp
    
    var thread: Thread?
    var replyUser: User?
    
    var id: String {
        return replyId ?? UUID().uuidString
    }
}
