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
    @Published var characters: [Character] = []
    @Published var errorMessage: String?
    @Published var searchText = ""
    @Published var isLoading = false
    
    private let service: CharacterServiceProtocol
    private var searchTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()
    
    init(service: CharacterServiceProtocol = CharacterService()) {
        self.service = service
        
        loadInitialCharacters()
        setupSearch()
    }
    
    private func loadInitialCharacters() {
        Task {
            isLoading = true
            
            do {
                characters = try await service.searchCharacters(name: Strings.defaultSearch)
            } catch {
                handleError(error)
            }
            
            isLoading = false
        }
    }
    
    private func setupSearch() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .removeDuplicates()
            .sink { [weak self] text in
                self?.performSearch(text)
            }
            .store(in: &cancellables)
    }
    
    private func performSearch(_ text: String) {
        searchTask?.cancel()
        
        guard !text.isEmpty else {
            loadInitialCharacters()
            return
        }
        
        searchTask = Task {
            isLoading = true
            errorMessage = nil
            
            do {
                characters = try await service.searchCharacters(name: text)
            } catch {
                if !Task.isCancelled {
                    handleError(error)
                }
            }
            
            isLoading = false
        }
    }
    
    private func handleError(_ error: Error) {
        if let apiError = error as? APIError {
            errorMessage = apiError.localizedDescription
        } else {
            errorMessage = Strings.noResults
        }
        
        characters = []
    }
}

//MARK: - Constants
private struct Strings {
    static let defaultSearch = "rick"
    static let noResults = "No results found"
}
