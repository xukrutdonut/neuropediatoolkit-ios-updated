//
//  ToolCardView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct ToolCardView: View {
    let tool: Tool
    @State private var showingTool = false
    
    var body: some View {
        Button(action: {
            showingTool = true
        }) {
            VStack(spacing: 8) {
                Image(systemName: tool.imageName)
                    .font(.system(size: 32))
                    .foregroundColor(.neuropediaBlue)
                    .frame(height: 40)
                
                Text(tool.name)
                    .font(.caption)
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, minHeight: 100)
            .padding(.vertical, 12)
            .padding(.horizontal, 8)
            .background(Color.neuropediaLightBlue)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.neuropediaBlue.opacity(0.3), lineWidth: 1)
            )
        }
        .sheet(isPresented: $showingTool) {
            switch tool.type {
            case .web(let url):
                WebViewSheet(url: URL(string: url)!, title: tool.name)
            case .local(let view):
                NavigationView {
                    view
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .navigationBarTrailing) {
                                Button("Cerrar") {
                                    showingTool = false
                                }
                            }
                        }
                }
            }
        }
    }
}

struct ToolCardView_Previews: PreviewProvider {
    static var previews: some View {
        ToolCardView(tool: Tool(name: "Test Tool", url: "https://example.com", imageName: "doc.text"))
            .previewLayout(.sizeThatFits)
            .padding()
    }
}