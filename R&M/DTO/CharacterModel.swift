//
//  CharacterModel.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//
    

import Foundation

struct CharacterResponse: Codable {
    let results: [Character]
}

struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let origin: Origin
    let image: String
    let created: String
    
    struct Origin: Codable {
        let name: String
    }
}
