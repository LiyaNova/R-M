//
//  CharacterService.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import Foundation

protocol CharacterServiceProtocol {
    func searchCharacters(name: String) async throws -> [Character]
}

final class CharacterService: CharacterServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol = NetworkService()) {
        self.apiService = apiService
    }
    
    func searchCharacters(name: String) async throws -> [Character] {
        let endpoint = Endpoint(
            path: "/character/",
            queryItems: [URLQueryItem(name: "name", value: name)]
        )
        
        let response: CharacterResponse = try await apiService.get(endpoint)
        
        return response.results
    }
}
