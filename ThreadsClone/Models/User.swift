//
//  User.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import Foundation

struct User: Identifiable, Codable, Hashable {
    let id: String
    let fullName: String
    let userName: String
    let email: String
    var profileImageUrl: String?
    var bio: String?
}
