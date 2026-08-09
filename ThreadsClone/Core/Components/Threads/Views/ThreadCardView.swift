//
//  ThreadCard.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 03/08/2026.
//

import FirebaseCore
import SwiftUI

struct ThreadCardView: View {
    let thread: Thread

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            CircularProfileImageView(user: thread.user, size: .small)

            VStack(alignment: .leading) {
                HStack {
                    Text(thread.user?.userName ?? "")
                        .font(.footnote)
                        .fontWeight(.bold)

                    Spacer()

                    Text(thread.timestamp.timestampString())
                        .font(.caption)
                        .foregroundStyle(.gray)

                    Button {

                    } label: {
                        Image(systemName: "ellipsis")
                    }
                    .tint(.primary)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(thread.caption)
                        .font(.footnote)
                        .multilineTextAlignment(.leading)

                    ContentActionButtonsView(thread: thread)
                }
            }
        }
        .padding()

        Divider()
    }
}

#Preview {
    ThreadCardView(
        thread: Thread(
            ownerUid: "",
            caption: "This is just a testing caption",
            timestamp: Timestamp(),
            likes: 0,
            replyCount: 0,
        )
    )
}
