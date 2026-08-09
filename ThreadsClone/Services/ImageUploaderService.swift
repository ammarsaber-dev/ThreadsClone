//
//  ImageUploaderService.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import Supabase
import SwiftUI

@MainActor
class ImageUploaderService {
    private let supabaseClient: SupabaseClient

    init() {
        self.supabaseClient = SupabaseClient.init(
            supabaseURL: URL(string: SupabaseConstants.projectURLString)!,
            supabaseKey: SupabaseConstants.projectAPIKey,
            options: SupabaseClientOptions(
                auth: SupabaseClientOptions.AuthOptions(
                    emitLocalSessionAsInitialSession: true
                )
            )
        )
    }

    func uploadProfileImage(for user: User, _ image: UIImage) async throws
        -> String?
    {
        let path = "\(user.id)/avatar.jpg"

        guard let imageData = image.jpegData(compressionQuality: 0.25) else {
            return nil
        }

        try await supabaseClient.storage.from("profilePics")
            .upload(
                path,
                data: imageData
            )

        let publicURL = try supabaseClient.storage.from("profilePics")
            .getPublicURL(path: path)

        return publicURL.absoluteString
    }
}
