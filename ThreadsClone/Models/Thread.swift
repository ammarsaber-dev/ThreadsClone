//
//  Thread.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 06/08/2026.
//

import FirebaseCore
import FirebaseFirestore
import Foundation

struct Thread: Identifiable, Codable, Hashable {
    @DocumentID var threadId: String?
    let ownerUid: String
    let caption: String
    let timestamp: Timestamp
    var likes: Int
    var replyCount: Int
    
    var didLike: Bool? = false

    var id: String {
        threadId ?? UUID().uuidString
    }

    var user: User?
}
