//
//  DesarrolloPsicomotorView.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import SwiftUI

struct DesarrolloPsicomotorView: View {
    let hitos = [
        EdadHitos(
            edad: "2 meses",
            motorGrueso: ["Levanta cabeza en prono", "Control cefálico parcial"],
            motorFino: ["Sigue objetos con la mirada", "Manos abiertas ocasionalmente"],
            lenguaje: ["Sonríe socialmente", "Vocaliza (ahh, ohh)"],
            social: ["Responde a estímulos sociales", "Contacto visual"]
        ),
        EdadHitos(
            edad: "4 meses",
            motorGrueso: ["Control cefálico completo", "Se voltea prono a supino"],
            motorFino: ["Prensión voluntaria", "Se lleva manos a línea media"],
            lenguaje: ["Ríe a carcajadas", "Balbucea"],
            social: ["Reconoce personas familiares", "Juega con manos"]
        ),
        EdadHitos(
            edad: "6 meses",
            motorGrueso: ["Se sienta con apoyo", "Se voltea en ambas direcciones"],
            motorFino: ["Transferencia mano a mano", "Prensión palmar"],
            lenguaje: ["Balbucea sílabas (ba-ba, ma-ma)", "Responde a su nombre"],
            social: ["Extraña a desconocidos", "Juega peek-a-boo"]
        ),
        EdadHitos(
            edad: "9 meses",
            motorGrueso: ["Se sienta sin apoyo", "Gateo", "Se para con apoyo"],
            motorFino: ["Prensión en pinza", "Índice señalador"],
            lenguaje: ["Primeras palabras con significado", "Entiende 'no'"],
            social: ["Ansiedad de separación", "Imitación"]
        ),
        EdadHitos(
            edad: "12 meses",
            motorGrueso: ["Camina con apoyo", "Se para solo"],
            motorFino: ["Prensión en pinza fina", "Suelta objetos voluntariamente"],
            lenguaje: ["2-3 palabras claras", "Sigue órdenes simples"],
            social: ["Juegos imitativos", "Usa gestos comunicativos"]
        ),
        EdadHitos(
            edad: "18 meses",
            motorGrueso: ["Camina solo", "Sube escaleras gateando"],
            motorFino: ["Torre de 3 cubos", "Garabateo espontáneo"],
            lenguaje: ["10-25 palabras", "Señala partes del cuerpo"],
            social: ["Juego simbólico simple", "Ayuda a vestirse"]
        ),
        EdadHitos(
            edad: "24 meses",
            motorGrueso: ["Corre", "Salta con ambos pies", "Sube escaleras alternando"],
            motorFino: ["Torre de 6 cubos", "Copia línea vertical"],
            lenguaje: ["Frases de 2 palabras", "50+ palabras"],
            social: ["Juego paralelo", "Control de esfínteres inicia"]
        ),
        EdadHitos(
            edad: "3 años",
            motorGrueso: ["Pedalea triciclo", "Se para en un pie"],
            motorFino: ["Torre de 9 cubos", "Copia círculo"],
            lenguaje: ["Frases de 3 palabras", "Pregunta '¿qué?'"],
            social: ["Juego asociativo", "Toilet training"]
        ),
        EdadHitos(
            edad: "4 años",
            motorGrueso: ["Salta en un pie", "Atrapa pelota"],
            motorFino: ["Copia cruz", "Dibuja persona (3 partes)"],
            lenguaje: ["Oraciones completas", "Cuenta historias"],
            social: ["Juego cooperativo", "Sigue reglas simples"]
        ),
        EdadHitos(
            edad: "5 años",
            motorGrueso: ["Camina en talones", "Salta alternando pies"],
            motorFino: ["Copia triángulo", "Dibuja persona (6+ partes)"],
            lenguaje: ["Gramática madura", "Pregunta '¿por qué?'"],
            social: ["Amistades", "Entender reglas sociales"]
        )
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "figure.child.circle")
                            .foregroundColor(.neuropediaBlue)
                            .font(.title2)
                        Text("Desarrollo Psicomotor")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Text("Hitos del desarrollo de 2 meses a 5 años")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                // Lista de hitos por edad
                LazyVStack(spacing: 15) {
                    ForEach(hitos, id: \.edad) { hito in
                        HitosEdadView(hitos: hito)
                    }
                }
                .padding(.horizontal)
                
                // Información importante
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.blue)
                        Text("Información Importante")
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("• Los hitos son aproximados, existe variabilidad normal")
                        Text("• Considerar edad corregida en prematuros")
                        Text("• La regresión de habilidades es siempre patológica")
                        Text("• Evaluar todas las áreas del desarrollo")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Advertencia
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.orange)
                        Text("Advertencia")
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    
                    Text("Esta es una guía de referencia. La evaluación del desarrollo debe ser realizada por profesionales capacitados utilizando herramientas estandarizadas.")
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
        .navigationTitle("Desarrollo Motor")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct EdadHitos {
    let edad: String
    let motorGrueso: [String]
    let motorFino: [String]
    let lenguaje: [String]
    let social: [String]
}

struct HitosEdadView: View {
    let hitos: EdadHitos
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Header con edad
            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    isExpanded.toggle()
                }
            }) {
                HStack {
                    Text(hitos.edad)
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.neuropediaBlue)
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.neuropediaBlue)
                        .font(.system(size: 14, weight: .semibold))
                }
            }
            
            // Contenido expandible
            if isExpanded {
                VStack(alignment: .leading, spacing: 15) {
                    // Motor Grueso
                    AreaDesarrolloView(
                        titulo: "Motor Grueso",
                        items: hitos.motorGrueso,
                        color: .red
                    )
                    
                    // Motor Fino
                    AreaDesarrolloView(
                        titulo: "Motor Fino",
                        items: hitos.motorFino,
                        color: .blue
                    )
                    
                    // Lenguaje
                    AreaDesarrolloView(
                        titulo: "Lenguaje",
                        items: hitos.lenguaje,
                        color: .green
                    )
                    
                    // Social
                    AreaDesarrolloView(
                        titulo: "Personal-Social",
                        items: hitos.social,
                        color: .purple
                    )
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

struct AreaDesarrolloView: View {
    let titulo: String
    let items: [String]
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(titulo)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(color)
            
            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: 8) {
                    Circle()
                        .fill(color)
                        .frame(width: 4, height: 4)
                        .padding(.top, 6)
                    
                    Text(item)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                }
            }
        }
    }
}

struct DesarrolloPsicomotorView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            DesarrolloPsicomotorView()
        }
    }
}