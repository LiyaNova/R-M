//
//  NetworkServiceTests.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import XCTest
@testable import R_M

final class NetworkServiceTests: XCTestCase {
    var mockSession: MockURLSession!
    var networkService: NetworkService!
    
    override func setUp() {
        super.setUp()
        mockSession = MockURLSession()
        networkService = NetworkService(session: mockSession)
    }
    
    override func tearDown() {
        mockSession = nil
        networkService = nil
        super.tearDown()
    }
    
    func testRequestSuccessfullyDecodesData() async throws {
        let json = """
        {
            "results": [
                {
                    "id": 1,
                    "name": "Rick Sanchez",
                    "status": "Alive",
                    "species": "Human",
                    "type": "",
                    "origin": {"name": "Earth"},
                    "image": "https://example.com/rick.jpg",
                    "created": "2017-11-04T18:48:46.250Z"
                }
            ]
        }
        """
        mockSession.data = json.data(using: .utf8)
        mockSession.response = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )
        
        let endpoint = Endpoint(path: "/character/", queryItems: [])
        let result: CharacterResponse = try await networkService.get(endpoint)
        
        XCTAssertEqual(result.results.count, 1)
        XCTAssertEqual(result.results.first?.name, "Rick Sanchez")
    }
    
    func testRequestThrowsServerError() async {
        mockSession.data = Data()
        mockSession.response = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: 404,
            httpVersion: nil,
            headerFields: nil
        )
        
        let endpoint = Endpoint(path: "/character/", queryItems: [])
        
        do {
            let _: CharacterResponse = try await networkService.get(endpoint)
            XCTFail("Should throw serverError")
        } catch let error as APIError {
            if case .serverError(let statusCode) = error {
                XCTAssertEqual(statusCode, 404)
            } else {
                XCTFail("Wrong error type")
            }
        } catch {
            XCTFail("Wrong error type")
        }
    }
    
    func testRequestThrowsDecodingError() async {
        mockSession.data = "invalid json".data(using: .utf8)
        mockSession.response = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )
        
        let endpoint = Endpoint(path: "/character/", queryItems: [])
        
        do {
            let _: CharacterResponse = try await networkService.get(endpoint)
            XCTFail("Should throw decodingError")
        } catch let error as APIError {
            XCTAssertEqual(error, .decodingError)
        } catch {
            XCTFail("Wrong error type")
        }
    }
}


