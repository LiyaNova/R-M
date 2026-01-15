//
//  DetailRow.swift
//  for R&M
//
//  Created by Iuliia Filimonova on 15.01.2026
//


import SwiftUI

struct DetailRow: View {
    let title: String
    let info: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
                .textCase(.uppercase)
            
            Text(info)
                .font(.body)
        }
    }
}

