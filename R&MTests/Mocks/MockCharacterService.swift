//
//  MockCharacterService.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import Foundation
@testable import R_M

class MockCharacterService: CharacterServiceProtocol {
    var mockCharacters: [Character] = []
    var shouldThrowError = false
    var error: Error = APIError.serverError(statusCode: 500)
    
    func searchCharacters(name: String) async throws -> [Character] {
        if shouldThrowError {
            throw error
        }
        return mockCharacters
    }
}
