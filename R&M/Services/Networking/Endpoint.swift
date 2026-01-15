//
//  Endpoint.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import Foundation

struct Endpoint {
    let path: String
    let queryItems: [URLQueryItem]
    
    var url: URL? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "rickandmortyapi.com"
        components.path = "/api\(path)"
        components.queryItems = queryItems.isEmpty ? nil : queryItems
        
        return components.url
    }
}
