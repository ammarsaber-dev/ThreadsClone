//
//  LoginViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import Foundation

@Observable
final class LoginViewModel {
    var email = ""
    var password = ""
    
    func login() async throws {
        try await AuthService.shared.login(withEmail: email, password: password)
    }
}
