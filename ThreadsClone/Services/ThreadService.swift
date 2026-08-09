//
//  ThreadService.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 06/08/2026.
//

import Firebase
import FirebaseAuth
import FirebaseFirestore
import Foundation

struct ThreadService {
    static func uploadThread(_ thread: Thread) async throws {
        guard let threadData = try? Firestore.Encoder().encode(thread) else {
            return
        }
        try await Firestore.firestore().collection("threads").addDocument(
            data: threadData
        )
    }

    static func fetchThreads() async throws -> [Thread] {
        let snapshot =
            try await Firestore
            .firestore()
            .collection("threads")
            .order(by: "timestamp", descending: true)
            .getDocuments()

        // goes over all threads, check if each coming thread is a valid type of Thread and if not it returns nil and compactMap removes nils.
        return snapshot.documents.compactMap { thread in
            try? thread.data(as: Thread.self)
        }
    }

    static func fetchUserThreads(uid: String) async throws -> [Thread] {
        let snapshot =
            try await Firestore
            .firestore()
            .collection("threads")
            .whereField("ownerUid", isEqualTo: uid)
            .getDocuments()

        let threads = snapshot.documents.compactMap {
            try? $0.data(as: Thread.self)
        }

        return threads.sorted(by: {
            $0.timestamp.dateValue() > $1.timestamp.dateValue()
        })
    }
    
    static func fetchThreadReplies(forUser user: User) async throws -> [ThreadReply] {
        let snapshot =
        try await FirestoreConstants
            .RepliesCollection
            .whereField("threadReplyOwnerUid", isEqualTo: user.id)
            .getDocuments()
        
        var replies = snapshot.documents.compactMap({ try? $0.data(as: ThreadReply.self) })
        
        for i in 0..<replies.count {
            replies[i].replyUser = user
        }
        
        return replies
    }
    
    static func fetchThread(threadId: String) async throws -> Thread {
        let snapshot = try await FirestoreConstants.ThreadsCollection
            .document(threadId)
            .getDocument()
        
        return try snapshot.data(as: Thread.self)
    }
}

// MARK: Likes
extension ThreadService {
    static func likeThread(_ thread: Thread) async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }

        let threadRef = FirestoreConstants.ThreadsCollection
            .document(thread.id)

        async let _ =
            try await threadRef
            .collection("thread-likes")
            .document(uid)
            .setData([:])

        async let _ =
            try await threadRef
            .updateData(["likes": thread.likes + 1])

        async let _ = try await FirestoreConstants.UsersCollection
            .document(uid)
            .collection("user-likes")
            .document(thread.id)
            .setData([:])
    }

    static func unlikeThread(_ thread: Thread) async throws {
        guard thread.likes > 0 else { return }

        guard let uid = Auth.auth().currentUser?.uid else { return }

        let threadRef = FirestoreConstants.ThreadsCollection
            .document(thread.id)

        async let _ =
            try await threadRef
            .collection("thread-likes")
            .document(uid)
            .delete()

        async let _ = try await FirestoreConstants.UsersCollection
            .document(uid)
            .collection("user-likes")
            .document(thread.id)
            .delete()

        async let _ =
            try await threadRef
            .updateData(["likes": thread.likes - 1])
    }

    static func checkIfUserLikedThread(_ thread: Thread) async throws -> Bool {
        guard let uid = Auth.auth().currentUser?.uid else { return false }

        // if the user liked the thread it will be in the user-likes collection, get the id of the thread and return if it exists or not.
        let snapshot = try await FirestoreConstants.UsersCollection
            .document(uid)
            .collection("user-likes")
            .document(thread.id)
            .getDocument()

        return snapshot.exists
    }
}
