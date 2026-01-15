//
//  MockURLSession.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import Foundation
@testable import R_M

class MockURLSession: URLSessionProtocol {
    var data: Data?
    var response: URLResponse?
    var error: Error?
    
    func data(from url: URL) async throws -> (Data, URLResponse) {
        if let error = error {
            throw error
        }
        return (data ?? Data(), response ?? URLResponse())
    }
}

