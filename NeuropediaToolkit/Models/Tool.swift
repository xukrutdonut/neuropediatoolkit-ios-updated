//
//  Tool.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import Foundation
import SwiftUI

enum ToolType {
    case web(String)     // URL para herramientas web
    case local(AnyView)  // Vista local para calculadoras
}

struct Tool: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let type: ToolType
    let imageName: String
    
    // Inicializador para herramientas web
    init(name: String, url: String, imageName: String = "doc.text") {
        self.name = name
        self.type = .web(url)
        self.imageName = imageName
    }
    
    // Inicializador para herramientas locales
    init<Content: View>(name: String, localView: Content, imageName: String = "doc.text") {
        self.name = name
        self.type = .local(AnyView(localView))
        self.imageName = imageName
    }
    
    // Conformance a Hashable
    static func == (lhs: Tool, rhs: Tool) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}