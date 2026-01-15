//
//  APIError.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import Foundation

enum APIError: Error, Equatable {
    case invalidURL
    case invalidResponse
    case decodingError
    case serverError(statusCode: Int)
    
    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid response from server"
        case .decodingError:
            return "Failed to parse data"
        case .serverError(let code):
            return "Server error: \(code)"
        }
    }
}
