//
//  MainView.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import SwiftUI

struct MainView: View {
    @StateObject private var viewModel = CharacterViewModel()
    @StateObject private var router = Router()
    
    var body: some View {
        NavigationStack(path: $router.path) {
            VStack(spacing: 0) {
                SearchBar(text: $viewModel.searchText)
                
                if viewModel.isLoading {
                    Spacer()
                    ProgressView()
                        .scaleEffect(1.5)
                    Spacer()
                } else if viewModel.characters.isEmpty {
                    Spacer()
                    Text(Strings.noFoundMessage)
                        .foregroundColor(.gray)
                        .font(.headline)
                    Spacer()
                } else {
                    CharacterList(router: router, characters: viewModel.characters)
                }
            }
            .navigationTitle(Strings.title)
            .navigationDestination(for: Route.self) { route in
                routeView(for: route)
            }
        }
    }
    
    @ViewBuilder
    private func routeView(for route: Route) -> some View {
        switch route {
        case .characterDetail(let character):
            CharacterDetailView(character: character)
        }
    }
}

//MARK: - Constants
private struct Strings {
    static let title = "Rick and Morty"
    static let noFoundMessage = "No characters found"
}
