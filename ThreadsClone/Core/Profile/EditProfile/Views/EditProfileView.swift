//
//  EditProfileView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 04/08/2026.
//

import SwiftUI
import PhotosUI

struct EditProfileView: View {
    let user: User
    
    @State var viewModel = EditProfileViewModel()

    @Environment(\.dismiss) var dismiss

    @State private var name = ""
    @State private var bio = ""
    @State private var link = ""
    @State private var isPrivateProfile = false

    var body: some View {
        
        NavigationStack {
            Form {
                HStack {
                    VStack(alignment: .leading) {
                        Text("Name")
                            .fontWeight(.semibold)
                        TextField("", text: $name)
                    }
                    
                    PhotosPicker(selection: $viewModel.selectedItem) { [profileImage = viewModel.profileImage] in
                        if let image = profileImage {
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 40, height: 40)
                                .clipShape(.circle)
                        } else {
                            CircularProfileImageView(user: user, size: .small)
                        }
                    }
                }

                VStack(alignment: .leading) {
                    Text("Bio")
                        .fontWeight(.semibold)
                    TextField("", text: $bio, axis: .vertical)
                }

                VStack(alignment: .leading) {
                    Text("Link")
                        .fontWeight(.semibold)
                    TextField("", text: $link)
                }

                HStack {
                    Text("Private profile")
                        .fontWeight(.semibold)
                    Toggle("", isOn: $isPrivateProfile)
                }

            }
            .font(.footnote)
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                .sharedBackgroundVisibility(.hidden)

                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        Task {
                            try await viewModel.updateUserData()
                        }
                        dismiss()
                    }
                }
                .sharedBackgroundVisibility(.hidden)
            }
        }
    }
}

#Preview {
    EditProfileView(user: User(id: "blah", fullName: "Ammar Saber", userName: "ammarsaber.dev", email: "ammarsaber.dev@test.com"))
}
