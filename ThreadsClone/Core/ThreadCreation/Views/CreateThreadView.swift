//
//  CreateThreadView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 03/08/2026.
//

import SwiftUI

struct CreateThreadView: View {
    @State private var viewModel = CreateThreadViewModel()
    @Environment(\.dismiss) var dismiss

    @State private var caption = ""
    
    private var user: User? {
        UserService.shared.currentUser
    }

    var body: some View {
        NavigationStack {
            VStack {
                HStack(alignment: .top) {
                    CircularProfileImageView(user: user, size: .small)

                    VStack(alignment: .leading) {
                        Text(user?.userName ?? "")
                            .font(.footnote)
                            .fontWeight(.semibold)

                        TextField(
                            "Start a thread...",
                            text: $caption,
                            axis: .vertical
                        )
                    }

                    Button {
                        caption = ""
                    } label: {
                        Image(systemName: "xmark")
                            .resizable()
                            .frame(width: 12, height: 12)
                            .foregroundStyle(.gray)
                    }
                    .disabled(caption.isEmpty)
                    .opacity(!caption.isEmpty ? 1 : 0.5)
                }
                Spacer()
            }
            .padding()
            .navigationTitle("New Thread")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                .sharedBackgroundVisibility(.hidden)

                ToolbarItem(placement: .topBarTrailing) {
                    Button("Post") {
                        Task {
                            try await viewModel.uploadThread(
                                withContent: caption
                            )
                            
                            dismiss()
                        }
                    }
                    .fontWeight(.semibold)
                    .disabled(caption.isEmpty)
                    .opacity(!caption.isEmpty ? 1 : 0.5)
                }
                .sharedBackgroundVisibility(.hidden)
            }
        }
    }
}

#Preview {
    CreateThreadView()
}
