//
//  SearchBar.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import SwiftUI

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: Strings.magnifyingGlass)
                .foregroundColor(.gray)
            
            TextField(Strings.searchPrompt, text: $text)
                .textFieldStyle(PlainTextFieldStyle())
                .autocorrectionDisabled()
            
            if !text.isEmpty {
                Button(action: {
                    text = ""
                }) {
                    Image(systemName: Strings.circleFill)
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(10)
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
}

//MARK: - Constants
private struct Strings {
    static let searchPrompt = "Search characters..."
    static let magnifyingGlass = "magnifyingglass"
    static let circleFill = "xmark.circle.fill"
}
