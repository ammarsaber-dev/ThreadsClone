//
//  ProfileViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import Foundation
import PhotosUI
import SwiftUI

@Observable
@MainActor
class MyProfileViewModel {
    var currentUser: User? {
        UserService.shared.currentUser
    }
    
    init() {}
}
