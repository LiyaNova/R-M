//
//  CharacterViewModelTests.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import XCTest
@testable import R_M

@MainActor
final class CharacterViewModelTests: XCTestCase {
    var viewModel: CharacterViewModel!
    var mockService: MockCharacterService!
    
    override func setUp() {
        super.setUp()
        mockService = MockCharacterService()
        viewModel = CharacterViewModel(service: mockService)
    }
    
    override func tearDown() {
        viewModel = nil
        mockService = nil
        super.tearDown()
    }
    
    func testLoadInitialCharactersSuccess() async {
        let expectedCharacters = [Character.mock(id: 1, name: "Rick")]
        mockService.mockCharacters = expectedCharacters
        
        viewModel = CharacterViewModel(service: mockService)
        try? await Task.sleep(nanoseconds: 100_000_000)
        
        XCTAssertEqual(viewModel.characters.count, 1)
        XCTAssertEqual(viewModel.characters.first?.name, "Rick")
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }
    
    func testLoadInitialCharactersFailure() async {
        mockService.shouldThrowError = true
        mockService.error = APIError.serverError(statusCode: 500)
        
        viewModel = CharacterViewModel(service: mockService)
        try? await Task.sleep(nanoseconds: 100_000_000)
        
        XCTAssertTrue(viewModel.characters.isEmpty)
        XCTAssertEqual(viewModel.errorMessage, "Server error: 500")
    }
    
    func testPerformSearchSuccess() async {
        let searchResults = [Character.mock(id: 2, name: "Morty")]
        mockService.mockCharacters = searchResults
        
        viewModel.searchText = "Morty"
        try? await Task.sleep(nanoseconds: 400_000_000)
        
        XCTAssertEqual(viewModel.characters.count, 1)
        XCTAssertEqual(viewModel.characters.first?.name, "Morty")
        XCTAssertNil(viewModel.errorMessage)
    }
    
    func testPerformSearchFailure() async {
        mockService.shouldThrowError = true
        mockService.error = APIError.decodingError
        
        viewModel.searchText = "Invalid"
        try? await Task.sleep(nanoseconds: 400_000_000)
        
        XCTAssertTrue(viewModel.characters.isEmpty)
        XCTAssertEqual(viewModel.errorMessage, "Failed to parse data")
    }
}

// MARK: - Mock Character
extension Character {
    static func mock(id: Int = 1, name: String = "Rick") -> Character {
        Character(id: id, name: name, status: "Alive", species: "Human", type: "", origin: Origin(name: "Earth"), image: "",created: "")
    }
}
