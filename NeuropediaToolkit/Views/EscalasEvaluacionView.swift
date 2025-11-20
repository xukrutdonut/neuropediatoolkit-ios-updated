//
//  EscalasEvaluacionView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct EscalasEvaluacionView: View {
    let escalas = [
        EscalaInfo(
            nombre: "Escala de Glasgow",
            descripcion: "Evaluación del nivel de conciencia",
            componentes: ["Apertura ocular (1-4)", "Respuesta verbal (1-5)", "Respuesta motora (1-6)"],
            interpretacion: "15: Normal, 13-14: Leve, 9-12: Moderado, 3-8: Severo"
        ),
        EscalaInfo(
            nombre: "APGAR",
            descripcion: "Evaluación del recién nacido al minuto 1 y 5",
            componentes: ["Frecuencia cardíaca", "Esfuerzo respiratorio", "Tono muscular", "Reflejos", "Color"],
            interpretacion: "7-10: Normal, 4-6: Moderado, 0-3: Severo"
        ),
        EscalaInfo(
            nombre: "Denver II",
            descripcion: "Screening del desarrollo infantil",
            componentes: ["Motor grueso", "Motor fino-adaptativo", "Lenguaje", "Personal-social"],
            interpretacion: "Normal, Dudoso, Anormal según edad cronológica"
        ),
        EscalaInfo(
            nombre: "Bayley III",
            descripcion: "Evaluación del desarrollo infantil temprano",
            componentes: ["Cognitivo", "Lenguaje", "Motor", "Social-emocional", "Comportamiento adaptativo"],
            interpretacion: "Puntuaciones estándar: Media 100, DS 15"
        ),
        EscalaInfo(
            nombre: "CARS-2",
            descripcion: "Autism Rating Scale - Segunda Edición",
            componentes: ["15 dominios de comportamiento", "Observación directa", "Historia del desarrollo"],
            interpretacion: "< 30: No autismo, 30-36.5: Leve-moderado, ≥ 37: Severo"
        ),
        EscalaInfo(
            nombre: "M-CHAT-R/F",
            descripcion: "Screening de autismo en niños 16-30 meses",
            componentes: ["20 preguntas yes/no", "Follow-up si es necesario", "Observación del comportamiento"],
            interpretacion: "Riesgo bajo, medio o alto según puntuación"
        ),
        EscalaInfo(
            nombre: "Conners-3",
            descripción: "Evaluación de TDAH y problemas relacionados",
            componentes: ["Inatención", "Hiperactividad/Impulsividad", "Problemas de aprendizaje", "Funcionamiento ejecutivo"],
            interpretacion: "T-scores: < 60 Normal, 60-64 Ligeramente elevado, 65-69 Moderadamente elevado, ≥ 70 Muy elevado"
        )
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "list.clipboard")
                            .foregroundColor(.neuropediaBlue)
                            .font(.title2)
                        Text("Escalas de Evaluación")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Text("Referencia rápida de escalas neurológicas y del desarrollo")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                // Lista de escalas
                LazyVStack(spacing: 15) {
                    ForEach(escalas, id: \.nombre) { escala in
                        EscalaCardView(escala: escala)
                    }
                }
                .padding(.horizontal)
                
                // Advertencia
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.orange)
                        Text("Advertencia Importante")
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    Text("Las escalas son herramientas de apoyo diagnóstico. Su aplicación e interpretación debe ser realizada por profesionales entrenados. No sustituyen la evaluación clínica completa.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color.orange.opacity(0.1))
                .cornerRadius(10)
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle("Escalas Evaluación")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct EscalaInfo {
    let nombre: String
    let descripcion: String
    let componentes: [String]
    let interpretacion: String
}

struct EscalaCardView: View {
    let escala: EscalaInfo
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Título y toggle
            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    isExpanded.toggle()
                }
            }) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(escala.nombre)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.neuropediaBlue)
                        
                        Text(escala.descripcion)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.neuropediaBlue)
                        .font(.system(size: 14, weight: .semibold))
                }
            }
            
            // Contenido expandible
            if isExpanded {
                VStack(alignment: .leading, spacing: 12) {
                    // Componentes
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Componentes:")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        
                        ForEach(escala.componentes, id: \.self) { componente in
                            HStack(alignment: .top, spacing: 8) {
                                Text("•")
                                    .foregroundColor(.neuropediaBlue)
                                Text(componente)
                                    .font(.caption)
                                Spacer()
                            }
                        }
                    }
                    
                    Divider()
                    
                    // Interpretación
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Interpretación:")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        
                        Text(escala.interpretacion)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .transition(.opacity.combined(with: .slide))
            }
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.neuropediaBlue.opacity(0.2), lineWidth: 1)
        )
    }
}

struct EscalasEvaluacionView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            EscalasEvaluacionView()
        }
    }
}