//
//  IndiceCefalometricoView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct IndiceCefalometricoView: View {
    @State private var diametroAP: String = ""  // Antero-posterior
    @State private var diametroLateral: String = ""  // Lateral
    @State private var resultado: String = ""
    @State private var showAlert = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "ruler")
                            .foregroundColor(.neuropediaBlue)
                            .font(.title2)
                        Text("Índice Cefalométrico")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Text("Calcula el índice cefálico y detecta braquicefalia/dolicocefalia")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                // Información
                VStack(alignment: .leading, spacing: 8) {
                    Text("¿Cómo medir?")
                        .font(.headline)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("• Diámetro Antero-Posterior: Desde la frente hasta la parte posterior de la cabeza")
                        Text("• Diámetro Lateral: La parte más ancha de la cabeza, por encima de las orejas")
                        Text("• Usar cinta métrica flexible o calibradores")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Formulario
                VStack(spacing: 15) {
                    // Diámetro Antero-Posterior
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Diámetro Antero-Posterior (cm)")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        TextField("Ej: 17.5", text: $diametroAP)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.decimalPad)
                    }
                    
                    // Diámetro Lateral
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Diámetro Lateral (cm)")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        TextField("Ej: 14.2", text: $diametroLateral)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.decimalPad)
                    }
                    
                    // Botón calcular
                    Button(action: calcularIndice) {
                        Text("Calcular Índice")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.neuropediaBlue)
                            .cornerRadius(10)
                    }
                    .padding(.top)
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(15)
                .padding(.horizontal)
                
                // Resultado
                if !resultado.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Resultado")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text(resultado)
                                .font(.body)
                                .padding()
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.neuropediaLightBlue)
                        .cornerRadius(10)
                        .padding(.horizontal)
                    }
                }
                
                // Referencia de valores
                VStack(alignment: .leading, spacing: 8) {
                    Text("Valores de Referencia")
                        .font(.headline)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("• Normal: 76-81%")
                        Text("• Dolicocefalia: < 76% (cabeza alargada)")
                        Text("• Braquicefalia leve: 81-85%")
                        Text("• Braquicefalia moderada: 85-90%")
                        Text("• Braquicefalia severa: > 90%")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(10)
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
                    
                    Text("Este cálculo es una herramienta de screening. La evaluación clínica debe incluir el contexto clínico completo y ser realizada por un profesional médico calificado.")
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
        .navigationTitle("Índice Cefálico")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Por favor ingresa valores numéricos válidos")
        }
    }
    
    private func calcularIndice() {
        guard let ap = Double(diametroAP),
              let lateral = Double(diametroLateral),
              ap > 0, lateral > 0 else {
            showAlert = true
            return
        }
        
        let indice = (lateral / ap) * 100
        let clasificacion = clasificarIndice(indice)
        
        resultado = """
        Diámetro Antero-Posterior: \(String(format: "%.1f", ap)) cm
        Diámetro Lateral: \(String(format: "%.1f", lateral)) cm
        
        Índice Cefálico: \(String(format: "%.1f", indice))%
        
        Clasificación: \(clasificacion.0)
        
        \(clasificacion.1)
        """
    }
    
    private func clasificarIndice(_ indice: Double) -> (String, String) {
        if indice < 76 {
            return ("Dolicocefalia", "Cabeza alargada. Puede requerir evaluación adicional.")
        } else if indice <= 81 {
            return ("Normal", "Forma craneal dentro de los parámetros normales.")
        } else if indice <= 85 {
            return ("Braquicefalia Leve", "Ligero achatamiento posterior. Seguimiento recomendado.")
        } else if indice <= 90 {
            return ("Braquicefalia Moderada", "Achatamiento moderado. Evaluación y posible tratamiento.")
        } else {
            return ("Braquicefalia Severa", "Achatamiento severo. Requiere evaluación especializada urgente.")
        }
    }
}

struct IndiceCefalometricoView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            IndiceCefalometricoView()
        }
    }
}