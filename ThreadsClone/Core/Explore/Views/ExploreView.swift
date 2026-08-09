//
//  ExploreView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 03/08/2026.
//

import SwiftUI

struct ExploreView: View {
    @State private var viewModel = ExploreViewModel()
    
    @State private var searchKeyword = ""

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                LazyVStack {
                    ForEach(viewModel.users) { user in
                        NavigationLink(value: user) {
                            VStack {
                                UserCardView(user: user)
                                Divider()
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                .navigationDestination(for: User.self) { user in
                    ProfileView(user: user)
                }
                .padding(.horizontal)
            }
            .searchable(
                text: $searchKeyword,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Search"
            )

            .navigationTitle("Search")
        }
    }
}

#Preview {
    ExploreView()
}
