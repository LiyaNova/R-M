//
//  MainView.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//
    

import SwiftUI

struct MainView: View {
    @StateObject private var viewModel = CharacterViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                SearchBar(text: $viewModel.searchText)
                
                if viewModel.isLoading {
                    Spacer()
                    ProgressView()
                        .scaleEffect(1.5)
                    Spacer()
                } else if viewModel.characters.isEmpty {
                    Spacer()
                    Text("No characters found")
                        .foregroundColor(.gray)
                        .font(.headline)
                    Spacer()
                } else {
                    CharacterList(characters: viewModel.characters)
                }
            }
            .navigationTitle("Rick and Morty")
        }
    }
    
}
