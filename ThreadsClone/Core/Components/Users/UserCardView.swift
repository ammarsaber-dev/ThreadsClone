//
//  UserCardView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 03/08/2026.
//

import SwiftUI

struct UserCardView: View {
    let user: User
    
    var body: some View {
        HStack {
            CircularProfileImageView(user: user, size: .small)

            VStack(alignment: .leading) {
                Text(user.fullName)
                    .fontWeight(.semibold)

                Text(user.userName)
            }
            .font(.footnote)

            Spacer()

            Button("Follow") {

            }
            .font(.subheadline)
            .fontWeight(.semibold)
            .tint(.primary)
            .padding(.vertical, 4)
            .padding(.horizontal, 24)
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(lineWidth: 1)
                    .foregroundStyle(.gray.opacity(0.5))
            }
        }
    }
}

#Preview {
    UserCardView(user: User(id: "blah", fullName: "Some One", userName: "someone", email: "someone@someone.com"))
}
