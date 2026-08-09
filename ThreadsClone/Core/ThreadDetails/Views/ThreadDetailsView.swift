//
//  ThreadDetailsView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 09/08/2026.
//

import FirebaseCore
import SwiftUI

struct ThreadDetailsView: View {
    let thread: Thread
    
    @State private var viewModel: ThreadDetailsViewModel
    
    init(thread: Thread) {
        self.thread = thread
        self._viewModel = State(wrappedValue: ThreadDetailsViewModel(thread: thread))
    }

    var body: some View {
        ScrollView {
            VStack {
                HStack {
                    CircularProfileImageView(user: thread.user, size: .small)

                    Text(thread.user?.userName ?? "")
                        .font(.footnote)
                        .fontWeight(.semibold)

                    Spacer()

                    Text(thread.timestamp.timestampString())
                        .font(.caption)
                        .foregroundStyle(.gray)
                    Button {

                    } label: {
                        Image(systemName: "ellipsis")
                            .foregroundStyle(.black)
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text(thread.caption)
                        .font(.subheadline)

                    ContentActionButtonsView(thread: thread)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Divider()
                    .padding(.vertical)
                
                LazyVStack {
                    ForEach(viewModel.replies) { reply in
                        ThreadReplyCardView(reply: reply)
                    }
                }
            }
        }
        .padding()
        .navigationTitle("Thread")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ThreadDetailsView(
        thread: Thread(
            ownerUid: "",
            caption: "This is a test thread btw.",
            timestamp: Timestamp(),
            likes: 2,
            replyCount: 3
        )
    )
}
