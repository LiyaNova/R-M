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

struct Character: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let origin: Origin
    let image: String
    let created: String
    
    var hasType: Bool {
        type != ""
    }
    
    var date: String {
        DataAdapter.formatDate(created)
    }
    
    init(id: Int, name: String, status: String, species: String, type: String, origin: Origin, image: String, created: String) {
        self.id = id
        self.name = name
        self.status = status
        self.species = species
        self.type = type
        self.origin = origin
        self.image = image
        self.created = created
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        id = try container.decode(Int.self, forKey: .id)
        name = try container.decodeIfPresent(String.self, forKey: .name) ?? Strings.defaultResponse
        status = try container.decodeIfPresent(String.self, forKey: .status) ?? Strings.defaultResponse
        species = try container.decodeIfPresent(String.self, forKey: .species) ?? Strings.defaultResponse
        type = try container.decodeIfPresent(String.self, forKey: .type) ?? ""
        origin = try container.decodeIfPresent(Origin.self, forKey: .origin) ?? Origin(name: Strings.defaultResponse)
        image = try container.decodeIfPresent(String.self, forKey: .image) ?? ""
        created = try container.decodeIfPresent(String.self, forKey: .created) ?? ""
    }
}

struct Origin: Codable, Hashable {
    let name: String
    
    init(name: String) {
        self.name = name
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decodeIfPresent(String.self, forKey: .name) ?? Strings.defaultResponse
    }
}

//MARK: - Constants
private struct Strings {
    static let defaultResponse = "Unknown"
}
