//
//  CharacterList.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import SwiftUI

struct CharacterList: View {
    @ObservedObject var router: Router
    let characters: [Character]
    
    var body: some View {
        List(characters) { character in
            Button {
                router.navigate(to: .characterDetail(character))
            } label: {
                CharacterRow(character: character)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
        .listStyle(PlainListStyle())
    }
}

