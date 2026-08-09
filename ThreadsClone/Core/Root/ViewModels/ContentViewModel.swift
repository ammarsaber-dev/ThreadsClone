//
//  ContentViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 04/08/2026.
//

import Foundation
import FirebaseAuth

@Observable
@MainActor
class ContentViewModel {
    var userSession: FirebaseAuth.User? {
        AuthService.shared.userSession
    }
    
    init() {}
}
