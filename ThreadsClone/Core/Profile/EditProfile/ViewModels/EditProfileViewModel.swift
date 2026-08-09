//
//  EditProfileViewModel.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import Foundation
import PhotosUI
import SwiftUI

@Observable
@MainActor
class EditProfileViewModel {
    var currentUser: User? {
        UserService.shared.currentUser
    }

    var selectedItem: PhotosPickerItem? {
        didSet {
            Task { await loadImage() }
        }
    }
    var profileImage: Image?

    private var uiImage: UIImage?

    init() {}

    func updateUserData() async throws {
        try await updateProfileImage()
    }

    func loadImage() async {
        guard let item = selectedItem else { return }

        guard let data = try? await item.loadTransferable(type: Data.self)
        else { return }
        guard let uiImage = UIImage(data: data) else { return }

        self.uiImage = uiImage
        self.profileImage = Image(uiImage: uiImage)
    }

    func updateProfileImage() async throws {
        guard let image = uiImage else { return }
        guard let user = currentUser else { return }

        do {
            guard let url = try await ImageUploaderService().uploadProfileImage(for: user, image) else { return }
            
            print("Uploaded to:", url)
            
            try await UserService.shared.updateUserProfileImage(with: url)

        } catch {
              print("Upload failed:", error)
          }

    }
}
