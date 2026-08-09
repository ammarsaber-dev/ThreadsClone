//
//  ThreadsTabView.swift
//  ThreadsClone
//
//  Created by Ammar Saber on 03/08/2026.
//

import SwiftUI

struct ThreadsTabView: View {
    @State private var selectedTab = 0
    @State private var previousSelectedTab = 0
    @State private var showCreateSheet = false

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("", systemImage: "house", value: 0) {
                FeedView()
            }

            Tab("", systemImage: "magnifyingglass", value: 1) {
                ExploreView()
            }

            Tab("", systemImage: "plus", value: 2) {}

            Tab("", systemImage: "heart", value: 3) {
                ActivityView()
            }

            Tab("", systemImage: "person", value: 4) {
                MyProfileView()
            }
        }
        .tint(.black)
        .onChange(of: selectedTab) { _, newValue in
            if selectedTab == 2 {
                showCreateSheet = true
            } else {
                previousSelectedTab = newValue
            }
            
        }
        .sheet(isPresented: $showCreateSheet) {
            selectedTab = previousSelectedTab
        } content: {
            CreateThreadView()
        }
    }
}

#Preview {
    ThreadsTabView()
}
