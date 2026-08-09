//
//  RegisterViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 04/08/2026.
//

import Foundation

@Observable
class RegisterViewModel {
    var fullName = ""
    var userName = ""
    var email = ""
    var password = ""

    @MainActor
    func createUser() async throws {
        try await AuthService.shared.createUser(
            withEmail: email,
            password: password,
            fullName: fullName,
            userName: userName
        )
    }
}
