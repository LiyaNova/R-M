//
//  CharacterViewModel.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//
    

import Foundation
import Combine

@MainActor
class CharacterViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var characters: [Character] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let service = CharacterService()
    private var searchTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadInitialCharacters()
        setupSearch()
    }
    
    private func loadInitialCharacters() {
        Task {
            isLoading = true
            do {
                let results = try await service.searchCharacters(name: "rick")
                characters = results
            } catch {
                errorMessage = "Failed to load characters"
            }
            isLoading = false
        }
    }
    
    private func setupSearch() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .sink { [weak self] text in
                self?.performSearch(text)
            }
            .store(in: &cancellables)
    }

    private func performSearch(_ text: String) {
        searchTask?.cancel()
        
        let searchQuery = text.isEmpty ? "rick" : text
        
        searchTask = Task {
            isLoading = true
            errorMessage = nil
            
            do {
                let results = try await service.searchCharacters(name: searchQuery)
                if !Task.isCancelled {
                    characters = results
                }
            } catch {
                if !Task.isCancelled {
                    errorMessage = "No results found"
                    characters = []
                }
            }
            
            isLoading = false
        }
    }
}
