//
//  ContentActionButtonsView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 06/08/2026.
//

import SwiftUI
import FirebaseCore

struct ContentActionButtonsView: View {
    @State private var viewModel: ContentActionButtonsViewModel

    @State private var showReplySheet = false

    private var thread: Thread {
        viewModel.thread
    }

    private var didLike: Bool {
        viewModel.thread.didLike ?? false
    }

    init(thread: Thread) {
        _viewModel = State(
            wrappedValue: ContentActionButtonsViewModel(thread: thread)
        )
    }

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Button {
                    toggleLike()
                } label: {
                    Image(systemName: didLike ? "heart.fill" : "heart")
                }
                .symbolEffect(
                    didLike ? .bounce.byLayer : .bounce.down,
                    value: didLike
                )
                .foregroundStyle(didLike ? .red : .primary)

                Button {
                    showReplySheet.toggle()
                } label: {
                    Image(systemName: "bubble.right")
                }

                Button {
                } label: {
                    Image(systemName: "arrow.rectanglepath")
                }

                Button {

                } label: {
                    Image(systemName: "paperplane")
                }
            }
            .padding(.vertical, 8)
            .tint(.primary)
            
            HStack(spacing: 4) {
                if thread.likes > 0 {
                    Text("^[\(thread.likes) like](inflect: true)")
                }
                
                if thread.likes > 0 && thread.replyCount > 0 {
                    Text("•")
                }
                
                if thread.replyCount > 0 {
                    Text("^[\(thread.replyCount) reply](inflect: true)")
                }
            }
            .foregroundStyle(.gray)
            .font(.caption)
        }
        .sheet(isPresented: $showReplySheet) {
            ThreadReplyView(thread: thread)
        }
    }

    func toggleLike() {
        Task {
            if didLike {
                try await viewModel.unlikeThread()
            } else {
                try await viewModel.likeThread()
            }
        }
    }
}


#Preview {
    ContentActionButtonsView(thread: Thread(
        ownerUid: "",
        caption: "This is just a testing caption",
        timestamp: Timestamp(),
        likes: 0,
        replyCount: 0,
    ))
}
