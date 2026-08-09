//
//  UserService.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

@Observable
@MainActor
class UserService {
    var currentUser: User?
    
    static let shared = UserService()
    
    init() {
        Task {
            try await fetchCurrentUser()
        }
    }
    
    func fetchCurrentUser() async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
        
        let user = try snapshot.data(as: User.self)
        self.currentUser = user
    }
    
    static func fetchUsers() async throws -> [User ] {
        guard let currentUid = Auth.auth().currentUser?.uid else { return [] }
        let snapshot = try await Firestore.firestore().collection("users").getDocuments()
        
        let users = snapshot.documents.compactMap { snap in
            try? snap.data(as: User.self)
        }
        
        return users.filter { user in
            user.id != currentUid
        }
    }
    
    static func fetchUser(withUid uid: String) async throws -> User {
        let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
        
        return try snapshot.data(as: User.self)
    }
    
    func reset() {
        self.currentUser = nil
    }
    
    
    func updateUserProfileImage(with imageURL: String) async throws {
        guard let currentUid = Auth.auth().currentUser?.uid else { return }
        try await Firestore.firestore().collection("users")
            .document(currentUid)
            .updateData([
                "profileImageUrl": imageURL
            ])
        
        self.currentUser?.profileImageUrl = imageURL
    }
}
