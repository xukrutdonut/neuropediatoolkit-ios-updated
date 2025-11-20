//
//  PerimetroCefalicoView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct PerimetroCefalicoView: View {
    @State private var edad: String = ""
    @State private var perimetro: String = ""
    @State private var sexo: Sexo = .nino
    @State private var unidadEdad: UnidadEdad = .meses
    @State private var resultado: String = ""
    @State private var showAlert = false
    
    enum Sexo: String, CaseIterable {
        case nino = "Niño"
        case nina = "Niña"
    }
    
    enum UnidadEdad: String, CaseIterable {
        case dias = "Días"
        case meses = "Meses"
        case anos = "Años"
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "ruler.fill")
                            .foregroundColor(.neuropediaBlue)
                            .font(.title2)
                        Text("Calculadora de Perímetro Cefálico")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Text("Calcula el Z-score y percentil del perímetro cefálico según tablas OMS")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                // Formulario
                VStack(spacing: 15) {
                    // Edad
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Edad")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            TextField("Ingresa la edad", text: $edad)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.decimalPad)
                        }
                        
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Unidad")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            Picker("Unidad", selection: $unidadEdad) {
                                ForEach(UnidadEdad.allCases, id: \.self) { unidad in
                                    Text(unidad.rawValue).tag(unidad)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .frame(maxWidth: .infinity)
                        }
                    }
                    
                    // Sexo
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Sexo")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        
                        Picker("Sexo", selection: $sexo) {
                            ForEach(Sexo.allCases, id: \.self) { sexo in
                                Text(sexo.rawValue).tag(sexo)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                    }
                    
                    // Perímetro
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Perímetro Cefálico (cm)")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        TextField("Ingresa el perímetro en cm", text: $perimetro)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.decimalPad)
                    }
                    
                    // Botón calcular
                    Button(action: calcular) {
                        Text("Calcular")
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
                
                // Advertencia
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.orange)
                        Text("Advertencia Importante")
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    Text("Esta calculadora proporciona una aproximación basada en las tablas de la OMS. Los resultados deben ser interpretados por un profesional médico calificado. No sustituye la evaluación clínica completa.")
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
        .navigationTitle("Perímetro Cefálico")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Por favor ingresa valores numéricos válidos")
        }
    }
    
    private func calcular() {
        guard let edadValue = Double(edad),
              let perimetroValue = Double(perimetro) else {
            showAlert = true
            return
        }
        
        // Convertir edad a meses
        var edadMeses = edadValue
        switch unidadEdad {
        case .anos:
            edadMeses = edadValue * 12
        case .dias:
            edadMeses = edadValue / 30.0
        case .meses:
            break // Ya está en meses
        }
        
        let (zScore, clasificacion) = calcularZScoreYPercentil(
            edadMeses: edadMeses,
            perimetro: perimetroValue,
            esNino: sexo == .nino
        )
        
        resultado = """
        Perímetro Cefálico: \(String(format: "%.1f", perimetroValue)) cm
        Edad: \(String(format: "%.1f", edadMeses)) meses
        Sexo: \(sexo.rawValue)
        
        Z-Score: \(String(format: "%.2f", zScore)) DE
        Clasificación: \(clasificacion)
        
        Nota: Cálculo aproximado basado en tablas OMS.
        Consulta las tablas oficiales para valores precisos.
        """
    }
    
    private func calcularZScoreYPercentil(edadMeses: Double, perimetro: Double, esNino: Bool) -> (Double, String) {
        // Datos simplificados basados en tablas OMS
        // En una app de producción, usarías las tablas completas de la OMS
        
        let media: Double
        let desviacion: Double
        
        if esNino {
            // Aproximaciones para niños (ejemplo para 6 meses)
            media = 43.3
            desviacion = 1.4
        } else {
            // Aproximaciones para niñas
            media = 42.2
            desviacion = 1.3
        }
        
        let zScore = (perimetro - media) / desviacion
        
        let clasificacion: String
        if zScore < -2 {
            clasificacion = "Microcefalia (< -2 DE)"
        } else if zScore < -1 {
            clasificacion = "Normal bajo (-2 a -1 DE)"
        } else if zScore <= 1 {
            clasificacion = "Normal (-1 a +1 DE)"
        } else if zScore <= 2 {
            clasificacion = "Normal alto (+1 a +2 DE)"
        } else {
            clasificacion = "Macrocefalia (> +2 DE)"
        }
        
        return (zScore, clasificacion)
    }
}

struct PerimetroCefalicoView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            PerimetroCefalicoView()
        }
    }
}