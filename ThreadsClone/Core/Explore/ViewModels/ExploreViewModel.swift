//
//  ExploreViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import Foundation

@Observable
class ExploreViewModel {
    var users = [User]()
    
    init() {
        Task {
            try await fetchUsers()
        }
    }
    
    private func fetchUsers() async throws {
        self.users = try await UserService.fetchUsers()
    }
}
