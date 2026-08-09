//
//  Constants.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import Firebase
import Foundation

enum SupabaseConstants {
    static let projectURLString = "https://rdalqhfjiwjodmplovfs.supabase.co"
    static let projectAPIKey =
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJkYWxxaGZqaXdqb2RtcGxvdmZzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODU5MzY5MzgsImV4cCI6MjEwMTUxMjkzOH0.71pgiewZDTM0q7dh7WeeSfRUZPo2PTeGe5cdbnpLGU4"
}

enum FirestoreConstants {
    private static let Root = Firestore.firestore()

    static let UsersCollection = Root.collection("users")
    static let ThreadsCollection = Root.collection("threads")
    static let FollowersCollection = Root.collection("followers")
    static let FollowingCollection = Root.collection("following")
    static let RepliesCollection = Root.collection("replies")
    static let ActivityCollection = Root.collection("activity")
}
