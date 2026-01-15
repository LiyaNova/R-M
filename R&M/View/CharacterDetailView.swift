//
//  CharacterDetailView.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import SwiftUI

struct CharacterDetailView: View {
    let character: Character
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: character.image)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                } placeholder: {
                    Color.gray.opacity(0.3)
                        .aspectRatio(1, contentMode: .fit)
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    DetailRow(title: Strings.species, info: character.species)
                    DetailRow(title: Strings.status, info: character.status)
                    DetailRow(title: Strings.origin, info: character.origin.name)
                    if character.hasType { DetailRow(title: Strings.type, info: character.type) }                    
                    DetailRow(title: Strings.created, info: DataAdapter.formatDate(character.created))
                }
                .padding(.horizontal)
            }
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.large)
    }
}

//MARK: - Constants
private struct Strings {
    static let species = "Species"
    static let status = "Status"
    static let origin = "Origin"
    static let type = "Type"
    static let created = "Created"
}
