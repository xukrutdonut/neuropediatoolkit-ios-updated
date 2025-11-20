//
//  ToolData.swift
//  NeuropediaToolkit
//
//  Created on 2024.
//

import Foundation
import SwiftUI

class ToolData {
    let sections: [Section]
    
    init() {
        self.sections = [
            // Calculadoras Locales - Nueva sección
            Section(title: "🧮 Calculadoras Locales", tools: [
                Tool(name: "Perímetro Cefálico", localView: PerimetroCefalicoView(), imageName: "ruler.fill"),
                Tool(name: "Índice Cefalométrico", localView: IndiceCefalometricoView(), imageName: "ruler"),
                Tool(name: "IMC Pediátrico", localView: IMCPediatricoView(), imageName: "figure.child.circle"),
                Tool(name: "Dosis Medicamentos", localView: CalculadoraDosisView(), imageName: "pills.fill"),
                Tool(name: "Desarrollo Psicomotor", localView: DesarrolloPsicomotorView(), imageName: "figure.child.circle"),
                Tool(name: "Escalas de Evaluación", localView: EscalasEvaluacionView(), imageName: "list.clipboard")
            ]),
            
            // Escalas y calculadoras web
            Section(title: "📊 Escalas y calculadoras", tools: [
                Tool(name: "Aplicación nutricional", url: "https://www.seghnp.org/nutricional/", imageName: "fork.knife"),
                Tool(name: "NIHSS-Ped", url: "https://neuropediatoolkit.org/pednihss/", imageName: "heart.text.square"),
                Tool(name: "PedCom", url: "https://neuropediatoolkit.org/pedcom/", imageName: "text.bubble"),
                Tool(name: "Método de Weaver", url: "https://neuropediatoolkit.org/metodo-de-weaver/", imageName: "function"),
                Tool(name: "Test de Haizea-Llevant", url: "http://46.202.131.191:32768/", imageName: "checkmark.square"),
                Tool(name: "Calculadora de puntuaciones normalizadas", url: "https://normapp.neuropedialab.org", imageName: "calculator")
            ]),
            
            // Aplicaciones móviles
            Section(title: "📱 Aplicaciones móviles", tools: [
                Tool(name: "Normscales", url: "https://play.google.com/store/apps/details?id=b.piskernik.normscales", imageName: "iphone"),
                Tool(name: "Smart Optometry", url: "https://play.google.com/store/apps/details?id=com.smartoptometry.smartoptometry.full&hl=es", imageName: "eye")
            ]),
            
            // Genética
            Section(title: "🧬 Genética", tools: [
                Tool(name: "Phenomyzer", url: "https://compbio.charite.de/phenomizer/", imageName: "dna"),
                Tool(name: "Decipher", url: "https://www.deciphergenomics.org/", imageName: "magnifyingglass"),
                Tool(name: "Rarechromo", url: "https://rarechromo.org/", imageName: "doc.text.magnifyingglass"),
                Tool(name: "Varsome", url: "https://varsome.com/", imageName: "chart.bar.doc.horizontal"),
                Tool(name: "Gene Reviews", url: "https://www.ncbi.nlm.nih.gov/books/NBK1116/", imageName: "book")
            ]),
            
            // Dismorfología
            Section(title: "👤 Dismorfología", tools: [
                Tool(name: "Elements of morphology", url: "https://elementsofmorphology.nih.gov/", imageName: "person.crop.square"),
                Tool(name: "The atlas of syndromic morphology", url: "https://syndrome-atlas.ca/", imageName: "person.2.square.stack"),
                Tool(name: "Atlas of human morphology", url: "https://research.nhgri.nih.gov/atlas/index.shtml", imageName: "person.crop.circle"),
                Tool(name: "Human phenotypes", url: "http://humanphenotypes.net/", imageName: "person.3")
            ]),
            
            // Enfermedades neurológicas
            Section(title: "🧠 Enfermedades neurológicas", tools: [
                Tool(name: "Learning EEG", url: "https://www.learningeeg.com/", imageName: "waveform.path.ecg"),
                Tool(name: "Neuromuscular diseases", url: "https://neuromuscular.wustl.edu/", imageName: "figure.walk"),
                Tool(name: "Epilepsy Diagnosis", url: "https://www.epilepsydiagnosis.org/", imageName: "brain.head.profile"),
                Tool(name: "Movement Disorder Genes", url: "https://www.mdsgene.org/", imageName: "move.3d"),
                Tool(name: "Neurochecklists", url: "https://neurochecklists.com/", imageName: "checklist")
            ]),
            
            // Metabólicas
            Section(title: "🧪 Metabólicas", tools: [
                Tool(name: "Vademecum Metabolicum", url: "http://www.vademetab.org/", imageName: "testtube.2"),
                Tool(name: "Treatable ID", url: "https://treatable-id.net", imageName: "pills")
            ]),
            
            // Neurorradiología
            Section(title: "🔬 Neurorradiología", tools: [
                Tool(name: "MRI of the Neonatal Brain", url: "https://www.mrineonatalbrain.com/", imageName: "brain"),
                Tool(name: "Radiopaedia", url: "https://radiopaedia.org/", imageName: "xray")
            ]),
            
            // Manejo terapéutico
            Section(title: "💊 Manejo terapéutico", tools: [
                Tool(name: "Treatabolome", url: "https://treatabolome.org/#/", imageName: "cross.case")
            ])
        ]
    }
}