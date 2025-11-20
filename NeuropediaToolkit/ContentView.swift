//
//  ContentView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct ContentView: View {
    let toolData = ToolData()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header with logo
                    VStack(spacing: 10) {
                        Image(systemName: "brain")
                            .font(.system(size: 60))
                            .foregroundColor(Color.neuropediaBlue)
                        
                        Text("NeuropediaToolkit")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(Color.neuropediaBlue)
                        
                        Text("Herramientas para la consulta neuropediátrica")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                    
                    // Sections
                    ForEach(toolData.sections, id: \.title) { section in
                        SectionView(section: section)
                    }
                }
                .padding(.bottom, 20)
            }
            .navigationTitle("")
            .navigationBarHidden(true)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

extension Color {
    static let neuropediaBlue = Color(red: 0.0, green: 0.45, blue: 0.66) // #0073a8
    static let neuropediaLightBlue = Color(red: 0.9, green: 0.95, blue: 1.0)
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}