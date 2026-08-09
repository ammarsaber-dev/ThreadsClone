//
//  ProfileFilter.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 03/08/2026.
//

import Foundation

enum ProfileFilter: Int, CaseIterable, Identifiable {
    case threads
    case replies

    var id: Int { return self.rawValue }
    var title: String {
        switch self {
        case .threads:
            return "Threads"
        case .replies:
            return "Replies"
        }
    }
}
