import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            // Fondo general de la app
            Color(UIColor.systemGray6).opacity(0.5)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // 1. Top Navigation Bar
                    HStack {
                        Image(systemName: "line.3.horizontal")
                            .font(.title2)
                        Spacer()
                        Text("MIND-LINK")
                            .font(.headline)
                            .fontWeight(.black)
                        Spacer()
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 32, height: 32)
                            .foregroundColor(Color(UIColor.darkGray))
                    }
                    .padding(.horizontal)
                    
                    // 2. Header Gigante
                    Text("Hola,\nSofía.")
                        .font(.system(size: 48, weight: .black))
                        .lineSpacing(-5)
                        .padding(.horizontal)
                    
                    // 3. Tarjeta de Clima Emocional (Gradiente)
                    VStack(spacing: 8) {
                        Image(systemName: "sun.max.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 40)
                            .foregroundColor(.white)
                        
                        Text("Despejado")
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 120)
                    .background(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.orange.opacity(0.4), Color.pink.opacity(0.3), Color.purple.opacity(0.3)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                    .padding(.horizontal)
                    
                    // 4. Botón Principal Oscuro (CORREGIDO)
                    Button(action: {
                        // Acción del check-in
                    }) {
                        HStack {
                            Image(systemName: "face.smiling.fill")
                                .font(.title3)
                            Text("Check-in rápido")
                                .fontWeight(.bold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(Color(white: 0.1)) // Gris oscuro elegante y nativo
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                    }
                    .padding(.horizontal)
                    
                    // 5. Grid de 2 Columnas (Journal y Cita)
                    HStack(spacing: 16) {
                        // Tarjeta Journal
                        VStack(alignment: .leading, spacing: 12) {
                            Circle()
                                .fill(Color.blue.opacity(0.1))
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Image(systemName: "pencil")
                                        .foregroundColor(.blue)
                                        .font(.system(size: 18, weight: .bold))
                                )
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Journal")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                Text("Continúa\nescribiendo")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                        .shadow(color: Color.black.opacity(0.02), radius: 10, x: 0, y: 5)
                        
                        // Tarjeta Cita
                        VStack(alignment: .leading, spacing: 12) {
                            Circle()
                                .fill(Color.gray.opacity(0.1))
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Image(systemName: "calendar")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 18, weight: .bold))
                                )
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("PRÓXIMA CITA")
                                    .font(.caption2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.gray)
                                    .kerning(1.2)
                                Text("Mañana")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                Text("4:00 PM")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                        .shadow(color: Color.black.opacity(0.02), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal)
                    
                    // 6. Tarjeta Preparar Sesión
                    HStack {
                        Circle()
                            .fill(Color.gray.opacity(0.15))
                            .frame(width: 50, height: 50)
                            .overlay(
                                Image(systemName: "text.justify")
                                    .foregroundColor(Color(UIColor.darkGray))
                            )
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Preparar sesión")
                                .font(.headline)
                                .fontWeight(.bold)
                            Text("Dra. Rivera")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.leading, 8)
                        
                        Spacer()
                        
                        Image(systemName: "arrow.right")
                            .foregroundColor(.black)
                            .font(.title3)
                    }
                    .padding(20)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                    .shadow(color: Color.black.opacity(0.02), radius: 10, x: 0, y: 5)
                    .padding(.horizontal)
                    
                    // Espacio inferior
                    Spacer().frame(height: 100)
                }
                .padding(.top, 10)
            }
            
            // 7. Botón de Ayuda
            VStack {
                Spacer()
                Button(action: {
                    // Acción de emergencia (Safety Plan)
                }) {
                    HStack {
                        Image(systemName: "lifepreserver.fill")
                            .font(.title3)
                        Text("Necesito ayuda")
                            .fontWeight(.bold)
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 16)
                    .background(Color(red: 0.6, green: 0.1, blue: 0.1))
                    .foregroundColor(.white)
                    .clipShape(Capsule())
                    .shadow(color: Color.red.opacity(0.3), radius: 10, x: 0, y: 5)
                }
                .padding(.bottom, 20) // Margen sobre la barra de pestañas nativa
            }
        }
    }
}

#Preview {
    HomeView()
}
