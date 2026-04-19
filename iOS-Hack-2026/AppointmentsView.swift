import SwiftUI

struct AppointmentsView: View {
    // Estado para saber qué horario está seleccionado
    @State private var selectedSlot: String = "JUE 194:00 PM"
    
    // Datos de prueba para iterar
    let slots = [
        (day: "MIÉ 18", time: "10:00 AM"),
        (day: "MIÉ 18", time: "2:30 PM"),
        (day: "JUE 19", time: "4:00 PM"),
        (day: "VIE 20", time: "9:15 AM")
    ]
    
    // Configuración de las columnas para el grid
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Fondo general
            Color(UIColor.systemGray6).opacity(0.4)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // 1. Top Navigation Bar
                    HStack {
                        Image(systemName: "arrow.left")
                            .font(.title2)
                        Spacer()
                        Image(systemName: "plus")
                            .font(.title2)
                    }
                    .padding(.horizontal)
                    
                    // 2. Header
                    Text("Tus\ncitas.")
                        .font(.system(size: 48, weight: .black))
                        .lineSpacing(-5)
                        .padding(.horizontal)
                    
                    // 3. Tarjeta de Cita Confirmada
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            // Badge Confirmada
                            Text("CONFIRMADA")
                                .font(.system(size: 10, weight: .bold))
                                .kerning(1.2)
                                .foregroundColor(.indigo)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.indigo.opacity(0.15))
                                .clipShape(Capsule())
                            
                            Spacer()
                            
                            // Avatar del doctor
                            Circle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .foregroundColor(.gray)
                                )
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Mañana, 4:00 PM")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("Dra. Rivera • Sesión completa (50 min)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        // Botón Apple Wallet
                        Button(action: {
                            // Acción Wallet
                        }) {
                            HStack {
                                Image(systemName: "wallet.pass.fill")
                                Text("Añadir a Apple Wallet")
                                    .fontWeight(.medium)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color(UIColor.systemGray5))
                            .foregroundColor(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                    }
                    .padding(24)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                    .shadow(color: Color.black.opacity(0.03), radius: 10, x: 0, y: 5)
                    .padding(.horizontal)
                    
                    // 4. Sección Reservar Nueva Cita
                    Text("Reservar nueva cita")
                        .font(.title3)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                        .padding(.top, 10)
                    
                    // 5. Grid de Horarios (CORREGIDO)
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(slots, id: \.day) { slot in
                            let identifier = "\(slot.day)\(slot.time)"
                            let isSelected = selectedSlot == identifier
                            
                            Button(action: {
                                selectedSlot = identifier
                            }) {
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack {
                                        Text(slot.day)
                                            .font(.caption)
                                            .fontWeight(.bold)
                                            .foregroundColor(isSelected ? .gray : .secondary)
                                        Spacer()
                                        if isSelected {
                                            Circle()
                                                .fill(Color.indigo)
                                                .frame(width: 8, height: 8)
                                        }
                                    }
                                    
                                    Text(slot.time)
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .foregroundColor(isSelected ? .white : .black)
                                }
                                .padding(20)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(isSelected ? Color(white: 0.1) : Color.white) // Color moderno y soportado
                                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                                .shadow(color: Color.black.opacity(isSelected ? 0.2 : 0.02), radius: 10, x: 0, y: 5)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer().frame(height: 120)
                }
                .padding(.top, 10)
            }
            
            // 6. Botón Inferior de Confirmación (CORREGIDO)
            VStack {
                Button(action: {
                    // Acción para confirmar la reserva
                }) {
                    Text("Confirmar sesión express (15 min)")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(Color(white: 0.1)) // Color moderno y soportado
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                        .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 30)
            }
        }
    }
}

#Preview {
    AppointmentsView()
}
