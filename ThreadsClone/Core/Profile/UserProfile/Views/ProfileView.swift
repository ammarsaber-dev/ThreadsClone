//
//  ProfileView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 03/08/2026.
//

import SwiftUI

struct ProfileView: View {
    let user: User

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading) {
                ProfileHeaderView(user: user)

                Button {

                } label: {
                    Text("Follow")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity)
                        .background(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                
                ProfileContentListView(user: user)
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    ProfileView(
        user: User(
            id: "x",
            fullName: "Ammar Mohamed",
            userName: "ammar.dev",
            email: "ammar@ammar.com"
        )
    )
}
