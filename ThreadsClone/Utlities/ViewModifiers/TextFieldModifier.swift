//
//  TextFieldModifier.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 02/08/2026.
//

import SwiftUI

struct TextFieldModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .padding()
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
