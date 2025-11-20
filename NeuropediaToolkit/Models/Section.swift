//
//  Section.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import Foundation

struct Section {
    let title: String
    let tools: [Tool]
    
    init(title: String, tools: [Tool]) {
        self.title = title
        self.tools = tools
    }
}