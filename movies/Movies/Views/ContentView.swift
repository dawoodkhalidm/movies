//
//  ContentView.swift
//  movies
//
//  Created by dawood on 24/12/2024.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @StateObject var viewModel = MoviesViewModel()
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationStack{
            TabView(selection: $selectedTab) {
                HomeView()
                    .tabItem {
                        Label("Home", systemImage: "house")
                    }.tag(0)
                FavoritesView(selectedTab: $selectedTab)
                    .tabItem {
                        Label("Favorites", systemImage: "star")
                    }.tag(1)
            }
            .environmentObject(viewModel)
        }
    }
}

#Preview {
    ContentView()
}
