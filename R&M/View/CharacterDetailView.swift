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
                    DetailRow(label: "Species", value: character.species)
                    DetailRow(label: "Status", value: character.status)
                    DetailRow(label: "Origin", value: character.origin.name)
                    
                    if !character.type.isEmpty {
                        DetailRow(label: "Type", value: character.type)
                    }
                    
                    DetailRow(label: "Created", value: formatDate(character.created))
                }
                .padding(.horizontal)
            }
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.large)
    }
    
    private func formatDate(_ dateString: String) -> String {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: dateString) else {
            return dateString
        }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .long
        displayFormatter.timeStyle = .short
        return displayFormatter.string(from: date)
    }
}


#Preview {
//    CharacterDetailView(character: <#Character#>)
}
