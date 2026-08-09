//
//  ThreadReplyCardView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 09/08/2026.
//

import SwiftUI

struct ThreadReplyCardView: View {
    let reply: ThreadReply

    private var user: User? {
        reply.replyUser
    }

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            CircularProfileImageView(user: user, size: .small)

            VStack(alignment: .leading) {
                HStack {
                    Text(user?.userName ?? "")
                        .font(.footnote)
                        .fontWeight(.bold)

                    Spacer()

                    Text(reply.timestamp.timestampString())
                        .font(.caption)
                        .foregroundStyle(.gray)

                    Button {

                    } label: {
                        Image(systemName: "ellipsis")
                    }
                    .tint(.primary)
                }

                Text(reply.replyText)
                    .font(.footnote)
                    .multilineTextAlignment(.leading)
            }
        }
        .padding(.bottom)
    }
}

//#Preview {
//    ThreadReplyCardView()
//}
