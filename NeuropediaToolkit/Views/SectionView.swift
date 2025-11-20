//
//  SectionView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct SectionView: View {
    let section: Section
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(section.title)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.neuropediaBlue)
                .padding(.horizontal)
            
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(section.tools, id: \.id) { tool in
                    ToolCardView(tool: tool)
                }
            }
            .padding(.horizontal)
        }
    }
}

struct SectionView_Previews: PreviewProvider {
    static var previews: some View {
        SectionView(section: Section(title: "Test Section", tools: [
            Tool(name: "Test Tool 1", url: "https://example.com", imageName: "doc.text"),
            Tool(name: "Test Tool 2", url: "https://example.com", imageName: "calculator")
        ]))
    }
}