//
//  AuthService.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 04/08/2026.
//

import FirebaseAuth
import FirebaseFirestore

@Observable
@MainActor
class AuthService {

    var userSession: FirebaseAuth.User?

    static let shared = AuthService()

    init() {
        self.userSession = Auth.auth().currentUser
    }

    func login(withEmail email: String, password: String) async throws {
        do {
            let result = try await Auth.auth().signIn(
                withEmail: email,
                password: password
            )
            self.userSession = result.user
            try await UserService.shared.fetchCurrentUser()
            
        } catch {
            print(
                "DEBUG: Failed to create user with error \(error.localizedDescription)"
            )
        }
    }

    func createUser(
        withEmail email: String,
        password: String,
        fullName: String,
        userName: String
    ) async throws {
        do {
            let result = try await Auth.auth().createUser(
                withEmail: email,
                password: password
            )
            self.userSession = result.user
            try await uploadUserData(
                email: email,
                fullName: fullName,
                userName: userName,
                id: result.user.uid
            )

        } catch {
            print(
                "DEBUG: Failed to create user with error \(error.localizedDescription)"
            )
        }
    }

    func signOut() {
        try? Auth.auth().signOut()
        self.userSession = nil
        UserService.shared.reset()
    }

    private func uploadUserData(
        email: String,
        fullName: String,
        userName: String,
        id: String
    ) async throws {
        let user = User(
            id: id,
            fullName: fullName,
            userName: userName,
            email: email
        )
        guard let userData = try? Firestore.Encoder().encode(user) else {
            return
        }

        try await Firestore.firestore().collection("users")
            .document(id)
            .setData(userData)
        
        UserService.shared.currentUser = user
    }
}
