//
//  ThreadReplyProfileCardView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 09/08/2026.
//

import FirebaseCore
import SwiftUI

struct ThreadReplyProfileCardView: View {
    let reply: ThreadReply

    var body: some View {
        VStack(alignment: .leading) {
            if let thread = reply.thread {
                HStack(alignment: .top) {
                    VStack {
                        CircularProfileImageView(
                            user: thread.user,
                            size: .small
                        )

                        Rectangle()
                            .frame(width: 2)
                            .foregroundStyle(.gray)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(thread.user?.userName ?? "")
                                .fontWeight(.semibold)

                            Text(thread.caption)
                        }
                        .font(.footnote)

                        ContentActionButtonsView(thread: thread)
                    }
                    
                    Spacer()
                }
                .padding(.vertical)
                .fixedSize(horizontal: false, vertical: true)
            }
            
            HStack(alignment: .top) {
                CircularProfileImageView(user: reply.replyUser, size: .small)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(reply.replyUser?.userName ?? "")
                        .fontWeight(.semibold)
                    
                    Text(reply.replyText)
                }
                .font(.footnote)
            }
            
            Divider()
        }
        .padding(.horizontal)
    }
}

#Preview {
    ThreadReplyProfileCardView(
        reply: ThreadReply(
            threadId: "blah",
            replyText: "This is a reply text",
            threadReplyOwnerUid: "blah",
            threadOwnerUid: "blah",
            timestamp: Timestamp()
        )
    )
}
