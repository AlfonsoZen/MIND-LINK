import SwiftUI

struct JournalView: View {
    @State private var journalText: String = ""
    @State private var isRecording: Bool = false
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Fondo general
            Color(UIColor.systemGray6).opacity(0.5)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // 1. Top Navigation Bar
                    HStack {
                        Button(action: {
                            // Acción para regresar
                        }) {
                            Image(systemName: "arrow.left")
                                .font(.title3)
                                .foregroundColor(.black)
                        }
                        
                        Spacer()
                        
                        Text("JOURNAL")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .kerning(1.5)
                            .foregroundColor(.gray)
                        
                        Spacer()
                        
                        // Temporizador tipo píldora
                        HStack(spacing: 6) {
                            Image(systemName: "timer")
                                .font(.caption)
                            Text("15:00")
                                .font(.caption)
                                .fontWeight(.semibold)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(UIColor.systemGray5))
                        .clipShape(Capsule())
                        .foregroundColor(Color(UIColor.darkGray))
                    }
                    .padding(.horizontal)
                    
                    // 2. Header
                    Text("Respira y\nescribe.")
                        .font(.system(size: 48, weight: .black))
                        .lineSpacing(-5)
                        .padding(.horizontal)
                    
                    // 3. Tarjeta de Inspiración (Gradiente)
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "sparkles")
                                .foregroundColor(.pink)
                            Text("INSPIRATION")
                                .font(.caption)
                                .fontWeight(.bold)
                                .kerning(1.2)
                                .foregroundColor(Color(UIColor.darkGray))
                        }
                        
                        Text("¿Qué es lo que más te preocupa del examen de mañana?")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(24)
                    .background(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.pink.opacity(0.2), Color.purple.opacity(0.1), Color.orange.opacity(0.15)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                    .padding(.horizontal)
                    
                    // 4. Área de Escritura y Micrófono
                    ZStack(alignment: .bottomTrailing) {
                        // El lienzo en blanco
                        RoundedRectangle(cornerRadius: 30, style: .continuous)
                            .fill(Color.white)
                            .shadow(color: Color.black.opacity(0.02), radius: 10, x: 0, y: 5)
                        
                        // Editor de texto con placeholder personalizado
                        ZStack(alignment: .topLeading) {
                            if journalText.isEmpty {
                                Text("Empieza a escribir o usa tu voz para desahogarte...")
                                    .foregroundColor(.gray)
                                    .padding(.horizontal, 24)
                                    .padding(.vertical, 24)
                            }
                            
                            TextEditor(text: $journalText)
                                .scrollContentBackground(.hidden) // Para que el fondo blanco de la tarjeta se vea
                                .background(Color.clear)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                                .foregroundColor(.black)
                        }
                        
                        // 5. Botón de Dictado (Micrófono)
                        Button(action: {
                            isRecording.toggle()
                        }) {
                            Circle()
                                .fill(isRecording ? Color.red.opacity(0.15) : Color.blue.opacity(0.15))
                                .frame(width: 56, height: 56)
                                .overlay(
                                    Image(systemName: "mic.fill")
                                        .font(.title2)
                                        .foregroundColor(isRecording ? .red : .blue)
                                )
                        }
                        .padding(20)
                    }
                    .frame(minHeight: 350) // Le damos altura suficiente para que parezca un diario
                    .padding(.horizontal)
                    
                    // Espacio para que se pueda scrollear encima del botón gigante
                    Spacer().frame(height: 100)
                }
                .padding(.top, 10)
            }
            
            // 6. Botón Principal Inferior
            Button(action: {
                // Acción para procesar el LLM
            }) {
                HStack {
                    Image(systemName: "sparkles")
                        .font(.title3)
                    Text("Terminar y Resumir")
                        .fontWeight(.bold)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(Color.blue)
                .foregroundColor(.white)
                .clipShape(Capsule())
                .shadow(color: Color.blue.opacity(0.3), radius: 10, x: 0, y: 5)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 30) // Margen inferior seguro
        }
    }
}

#Preview {
    JournalView()
}