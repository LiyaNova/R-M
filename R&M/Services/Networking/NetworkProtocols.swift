//
//  NetworkProtocols.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import Foundation

protocol APIServiceProtocol {
    func get<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

protocol URLSessionProtocol {
    func data(from url: URL) async throws -> (Data, URLResponse)
}

extension URLSession: URLSessionProtocol {}

