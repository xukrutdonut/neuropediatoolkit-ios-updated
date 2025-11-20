//
//  IMCPediatricoView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct IMCPediatricoView: View {
    @State private var edad: String = ""
    @State private var peso: String = ""
    @State private var talla: String = ""
    @State private var sexo: Sexo = .nino
    @State private var unidadEdad: UnidadEdad = .anos
    @State private var resultado: String = ""
    @State private var showAlert = false
    
    enum Sexo: String, CaseIterable {
        case nino = "Niño"
        case nina = "Niña"
    }
    
    enum UnidadEdad: String, CaseIterable {
        case meses = "Meses"
        case anos = "Años"
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "figure.child.circle")
                            .foregroundColor(.neuropediaBlue)
                            .font(.title2)
                        Text("IMC Pediátrico")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Text("Calcula el IMC y estado nutricional en niños")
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
                            TextField("Edad", text: $edad)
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
                    
                    // Peso
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Peso (kg)")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        TextField("Ej: 25.5", text: $peso)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.decimalPad)
                    }
                    
                    // Talla
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Talla (cm)")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        TextField("Ej: 120.5", text: $talla)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.decimalPad)
                    }
                    
                    // Botón calcular
                    Button(action: calcularIMC) {
                        Text("Calcular IMC")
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
                
                // Referencia de percentiles
                VStack(alignment: .leading, spacing: 8) {
                    Text("Clasificación Nutricional (OMS)")
                        .font(.headline)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("• Desnutrición severa: < P3")
                            .foregroundColor(.red)
                        Text("• Desnutrición moderada: P3 - P10")
                            .foregroundColor(.orange)
                        Text("• Normal: P10 - P85")
                            .foregroundColor(.green)
                        Text("• Sobrepeso: P85 - P97")
                            .foregroundColor(.orange)
                        Text("• Obesidad: > P97")
                            .foregroundColor(.red)
                    }
                    .font(.caption)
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
                    
                    Text("Este cálculo es una aproximación. Para evaluación nutricional precisa, consulte las tablas oficiales de la OMS y considere otros factores clínicos.")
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
        .navigationTitle("IMC Pediátrico")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Por favor ingresa valores numéricos válidos")
        }
    }
    
    private func calcularIMC() {
        guard let edadValue = Double(edad),
              let pesoValue = Double(peso),
              let tallaValue = Double(talla),
              pesoValue > 0, tallaValue > 0 else {
            showAlert = true
            return
        }
        
        // Convertir edad a años si es necesario
        var edadAnos = edadValue
        if unidadEdad == .meses {
            edadAnos = edadValue / 12.0
        }
        
        // Calcular IMC
        let tallaMts = tallaValue / 100
        let imc = pesoValue / (tallaMts * tallaMts)
        
        // Clasificación aproximada (en una app real usarías tablas OMS completas)
        let clasificacion = clasificarIMC(imc: imc, edadAnos: edadAnos, esNino: sexo == .nino)
        
        resultado = """
        Edad: \(String(format: "%.1f", edadAnos)) años
        Sexo: \(sexo.rawValue)
        Peso: \(String(format: "%.1f", pesoValue)) kg
        Talla: \(String(format: "%.1f", tallaValue)) cm
        
        IMC: \(String(format: "%.1f", imc)) kg/m²
        
        Clasificación: \(clasificacion.0)
        \(clasificacion.1)
        
        Nota: Valores aproximados. Consulte tablas OMS oficiales.
        """
    }
    
    private func clasificarIMC(imc: Double, edadAnos: Double, esNino: Bool) -> (String, String) {
        // Clasificación simplificada (en una app real usarías las tablas completas de la OMS)
        
        if edadAnos < 2 {
            return ("No aplicable", "Para menores de 2 años, use peso/talla en lugar de IMC")
        }
        
        // Valores aproximados para niños de edad escolar
        if imc < 14 {
            return ("Desnutrición severa", "Requiere evaluación médica urgente")
        } else if imc < 16 {
            return ("Desnutrición moderada", "Requiere seguimiento nutricional")
        } else if imc < 18.5 {
            return ("Bajo peso", "Monitorizar crecimiento")
        } else if imc < 25 {
            return ("Normal", "Estado nutricional adecuado")
        } else if imc < 30 {
            return ("Sobrepeso", "Considerar intervención nutricional")
        } else {
            return ("Obesidad", "Requiere evaluación y tratamiento especializado")
        }
    }
}

struct IMCPediatricoView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            IMCPediatricoView()
        }
    }
}