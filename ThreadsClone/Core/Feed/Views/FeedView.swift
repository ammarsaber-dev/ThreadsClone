//
//  FeedView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 03/08/2026.
//

import SwiftUI

struct FeedView: View {
    @State private var viewModel = FeedViewModel()
//    @Environment(\.refresh) private var refresh

    @State private var refreshAnimationTrigger = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                LazyVStack {
                    ForEach(viewModel.threads) { thread in
                        NavigationLink(value: thread) {
                            ThreadCardView(thread: thread)
                        }
                    }
                }
            }
            .refreshable {
                Task { try await viewModel.fetchThreads() }
            }
            .navigationTitle("Threads")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: Thread.self) { thread in
                ThreadDetailsView(thread: thread)
            }
//            .toolbar {
//                ToolbarItem(placement: .topBarTrailing) {
//                    Button {
//                        Task {
//                            await refresh?()
//                            refreshAnimationTrigger.toggle()
//                        }
//                    } label: {
//                        Image(systemName: "arrow.counterclockwise")
//                    }
//                    .symbolEffect(
//                        .rotate,
//                        options: .speed(1.5),
//                        value: refreshAnimationTrigger
//                    )
//                    .disabled(refresh == nil)
//                }
//                .sharedBackgroundVisibility(.hidden)
//            }
        }
    }
}

#Preview {
    FeedView()
}
