//
//  MyProfileView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import SwiftUI

struct MyProfileView: View {
    @State private var viewModel = MyProfileViewModel()

    @State private var showEditProfileView = false

    @State private var selectedFilter: ProfileFilter = .threads
    @Namespace private var filterAnimation

    private var currentUser: User? {
        return viewModel.currentUser
    }
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading) {
                    ProfileHeaderView(user: currentUser)

                    Button {
                        showEditProfileView = true
                    } label: {
                        Text("Edit Profile")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .padding(.vertical, 8)
                            .frame(maxWidth: .infinity)
                            .background(.white)
                            .foregroundStyle(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .overlay {
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(lineWidth: 1)
                                    .foregroundStyle(.gray)
                            }

                    }
                    .padding(.horizontal, 1)

                    if let user = currentUser {
                        ProfileContentListView(user: user)
                    } else {
                        ProgressView()
                    }
                }
            }
            .padding(.horizontal)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        AuthService.shared.signOut()
                    } label: {
                        Label(
                            "Profile Settings",
                            systemImage: "line.3.horizontal"
                        )
                    }
                }
                .sharedBackgroundVisibility(.hidden)
            }
            .sheet(isPresented: $showEditProfileView) {
                if let user = currentUser {
                    EditProfileView(user: user)
                }
            }
        }
    }

}

#Preview {
    MyProfileView()
}
