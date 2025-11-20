//
//  CalculadoraDosisView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct CalculadoraDosisView: View {
    @State private var peso: String = ""
    @State private var medicamento: Medicamento = .paracetamol
    @State private var resultado: String = ""
    @State private var showAlert = false
    
    enum Medicamento: String, CaseIterable {
        case paracetamol = "Paracetamol"
        case ibuprofeno = "Ibuprofeno"
        case amoxicilina = "Amoxicilina"
        case acidoValproico = "Ácido Valproico"
        case levetiracetam = "Levetiracetam"
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "pills.fill")
                            .foregroundColor(.neuropediaBlue)
                            .font(.title2)
                        Text("Calculadora de Dosis")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Text("Calcula dosis pediátricas de medicamentos comunes")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                // Formulario
                VStack(spacing: 15) {
                    // Peso
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Peso (kg)")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        TextField("Ingresa el peso en kg", text: $peso)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.decimalPad)
                    }
                    
                    // Medicamento
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Medicamento")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        
                        Picker("Medicamento", selection: $medicamento) {
                            ForEach(Medicamento.allCases, id: \.self) { med in
                                Text(med.rawValue).tag(med)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                    }
                    
                    // Botón calcular
                    Button(action: calcularDosis) {
                        Text("Calcular Dosis")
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
                
                // Advertencia de seguridad
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.red)
                        Text("⚠️ ADVERTENCIA CRÍTICA")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.red)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("• Este cálculo es ÚNICAMENTE orientativo")
                        Text("• SIEMPRE consulte con un médico antes de administrar")
                        Text("• Verifique contraindicaciones y alergias")
                        Text("• Consulte el vademécum para dosis precisas")
                        Text("• No sustituye el criterio médico profesional")
                    }
                    .font(.caption)
                    .foregroundColor(.red)
                }
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(10)
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle("Dosis Medicamentos")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Por favor ingresa un peso válido")
        }
    }
    
    private func calcularDosis() {
        guard let pesoValue = Double(peso), pesoValue > 0 else {
            showAlert = true
            return
        }
        
        switch medicamento {
        case .paracetamol:
            let dosis = pesoValue * 15 // 15 mg/kg/dosis
            resultado = """
            \(medicamento.rawValue)
            
            Dosis: 15 mg/kg/dosis
            Peso: \(String(format: "%.1f", pesoValue)) kg
            
            Dosis calculada: \(String(format: "%.1f", dosis)) mg
            Cada 4-6 horas
            Máximo: 4 dosis/día
            Dosis máxima diaria: \(String(format: "%.1f", dosis * 4)) mg
            
            ⚠️ ADVERTENCIA: Este cálculo es orientativo.
            Consulte siempre con un médico antes de administrar.
            """
            
        case .ibuprofeno:
            let dosis = pesoValue * 10 // 10 mg/kg/dosis
            resultado = """
            \(medicamento.rawValue)
            
            Dosis: 10 mg/kg/dosis
            Peso: \(String(format: "%.1f", pesoValue)) kg
            
            Dosis calculada: \(String(format: "%.1f", dosis)) mg
            Cada 6-8 horas
            Máximo: 40 mg/kg/día
            
            ⚠️ ADVERTENCIA: Este cálculo es orientativo.
            Consulte siempre con un médico antes de administrar.
            """
            
        case .amoxicilina:
            let dosisTotal = pesoValue * 40 // 40-50 mg/kg/día
            let dosisPorToma = dosisTotal / 3
            resultado = """
            \(medicamento.rawValue)
            
            Dosis: 40-50 mg/kg/día
            Peso: \(String(format: "%.1f", pesoValue)) kg
            
            Dosis total diaria: \(String(format: "%.1f", dosisTotal)) mg
            Dividir en 3 dosis
            Cada dosis: \(String(format: "%.1f", dosisPorToma)) mg
            
            ⚠️ ADVERTENCIA: Este cálculo es orientativo.
            Consulte siempre con un médico antes de administrar.
            """
            
        case .acidoValproico:
            let dosisTotal = pesoValue * 20 // 20-30 mg/kg/día inicial
            let dosisPorToma = dosisTotal / 2
            resultado = """
            \(medicamento.rawValue)
            
            Dosis inicial: 20-30 mg/kg/día
            Peso: \(String(format: "%.1f", pesoValue)) kg
            
            Dosis calculada: \(String(format: "%.1f", dosisTotal)) mg/día
            Dividir en 2 dosis
            Cada dosis: \(String(format: "%.1f", dosisPorToma)) mg
            
            NOTA: Requiere monitorización de niveles séricos
            
            ⚠️ ADVERTENCIA: Este cálculo es orientativo.
            Consulte siempre con un médico antes de administrar.
            """
            
        case .levetiracetam:
            let dosisTotal = pesoValue * 20 // 20 mg/kg/día inicial
            let dosisPorToma = dosisTotal / 2
            resultado = """
            \(medicamento.rawValue)
            
            Dosis inicial: 20 mg/kg/día
            Peso: \(String(format: "%.1f", pesoValue)) kg
            
            Dosis calculada: \(String(format: "%.1f", dosisTotal)) mg/día
            Dividir en 2 dosis
            Cada dosis: \(String(format: "%.1f", dosisPorToma)) mg
            
            ⚠️ ADVERTENCIA: Este cálculo es orientativo.
            Consulte siempre con un médico antes de administrar.
            """
        }
    }
}

struct CalculadoraDosisView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            CalculadoraDosisView()
        }
    }
}