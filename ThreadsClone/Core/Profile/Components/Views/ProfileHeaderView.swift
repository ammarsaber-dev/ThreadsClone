//
//  ProfileHeaderView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 05/08/2026.
//

import SwiftUI

struct ProfileHeaderView: View {
    var user: User?

    var body: some View {
        VStack(alignment: .leading) {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading) {
                    Text(user?.fullName ?? "")
                        .font(.title2)
                        .fontWeight(.semibold)

                    Text(user?.userName ?? "")
                        .font(.subheadline)
                }

                Spacer()

                CircularProfileImageView(user: user, size: .medium)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(user?.bio ?? "")
                    .font(.footnote)
                    .foregroundStyle(.black.secondary)
                    .containerRelativeFrame(.horizontal, alignment: .leading) {
                        width,
                        axis in
                        width * 0.7  // 60% of available container width
                    }
                Text("1000 followers")
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
        }
    }
}

#Preview {
    ProfileHeaderView(
        user: .init(
            id: "blah",
            fullName: "Ammar Saber",
            userName: "ammar_dev",
            email: "ammar.dev@ammar.com"
        )
    )
}
