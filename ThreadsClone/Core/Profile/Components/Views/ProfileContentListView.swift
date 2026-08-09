//
//  ProfileContentListView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import FirebaseAuth
import FirebaseCore
import SwiftUI

struct ProfileContentListView: View {
    @State private var viewModel: ProfileContentListViewModel

    @State private var selectedFilter: ProfileFilter = .threads
    @Namespace private var filterAnimation

    init(user: User) {
        self._viewModel = State(
            wrappedValue: ProfileContentListViewModel(user: user)
        )
    }

    var contentUnavailableMessage: String {
        viewModel.user.id == UserService.shared.currentUser?.id
            ? "No threads yet, create your first now!"
            : "User doesn't have threads yet."
    }

    var body: some View {
        VStack {
            HStack {
                ForEach(ProfileFilter.allCases) { filter in
                    VStack {
                        Text(filter.title)
                            .font(.subheadline)
                            .fontWeight(
                                selectedFilter == filter
                                    ? .semibold : .regular
                            )

                        if selectedFilter == filter {
                            Rectangle()
                                .foregroundStyle(.black)
                                .frame(height: 1)
                                .matchedGeometryEffect(
                                    id: filter,
                                    in: filterAnimation
                                )

                        } else {
                            Rectangle()
                                .foregroundStyle(.clear)
                                .frame(height: 1)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .onTapGesture {
                        withAnimation(.smooth) {
                            selectedFilter = filter
                        }
                    }
                }
            }

            LazyVStack {
                switch selectedFilter {
                case .threads:
                    Group {
                        if !viewModel.threads.isEmpty {
                            ForEach(viewModel.threads) { thread in
                                ThreadCardView(thread: thread)
                            }
                        } else {
                            VStack {
                                ContentUnavailableView(
                                    contentUnavailableMessage,
                                    systemImage: "long.text.page.and.pencil"
                                )
                            }
                            .padding(.top)
                        }
                    }
                    .transition(.move(edge: .leading))
                    
                case .replies:
                    ForEach(viewModel.replies) { reply in
                        ThreadReplyProfileCardView(reply: reply)
                    }
                    .transition(.move(edge: .trailing))
                }
            }
        }
        .padding(.vertical)
    }
}

#Preview {
    ProfileContentListView(
        user: User(id: "", fullName: "", userName: "", email: "")
    )
}
