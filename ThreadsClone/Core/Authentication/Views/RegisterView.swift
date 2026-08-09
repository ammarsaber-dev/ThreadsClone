//
//  RegisterView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 02/08/2026.
//

import SwiftUI

struct RegisterView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var viewModel = RegisterViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                Spacer()

                Image("threads-app-icon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .padding()

                VStack {
                    TextField("Email Address", text: $viewModel.email)
                        .keyboardType(.emailAddress)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .modifier(TextFieldModifier())

                    SecureField("Password", text: $viewModel.password)
                        .modifier(TextFieldModifier())

                    TextField("Full Name", text: $viewModel.fullName)
                        .modifier(TextFieldModifier())

                    TextField("Username", text: $viewModel.userName)
                        .keyboardType(.namePhonePad)
                        .textInputAutocapitalization(.never)
                        .modifier(TextFieldModifier())

                }
                .padding()

                Button {
                    Task {
                        try await viewModel.createUser()
                    }
                } label: {
                    Text("Sign Up")
                        .frame(maxWidth: .infinity)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .padding(.horizontal)
                }

                Spacer()

                Divider()

                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 4) {
                        Text("Already have an account?")
                        Text("Login now!")
                            .fontWeight(.semibold)
                    }
                    .font(.footnote)
                    .foregroundStyle(.black)
                }
                .padding(.vertical)
            }
        }
    }
}

#Preview {
    RegisterView()
}
