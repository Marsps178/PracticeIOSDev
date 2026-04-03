import SwiftUI

struct RegistroView: View {
    // Control de navegación para volver al Login
    @Environment(\.dismiss) var dismiss
    
    // Variables de estado
    @State private var nombre = ""
    @State private var correo = ""
    @State private var password = ""
    @State private var confirmarPassword = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 25) {
                    
                    // Encabezado
                    Text("Crea tu cuenta")
                        .font(.largeTitle)
                        .bold()
                        .padding(.top, 30)

                    // Formulario con Labels
                    VStack(alignment: .leading, spacing: 20) {
                        
                        // Campo Nombre
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Nombre Completo") // <--- El Label
                                .font(.headline)
                                .foregroundColor(.primary)
                            TextField("Ej. Juan Pérez", text: $nombre)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                        }

                        // Campo Correo
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Correo Electrónico") // <--- El Label
                                .font(.headline)
                                .foregroundColor(.primary)
                            TextField("ejemplo@correo.com", text: $correo)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                        }

                        // Campo Contraseña
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Contraseña") // <--- El Label
                                .font(.headline)
                                .foregroundColor(.primary)
                            SecureField("Mínimo 6 caracteres", text: $password)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                        }

                        // Campo Confirmar Contraseña
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Confirmar Contraseña") // <--- El Label
                                .font(.headline)
                                .foregroundColor(.primary)
                            SecureField("Repite tu contraseña", text: $confirmarPassword)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                        }
                    }
                    .padding(.horizontal, 35)

                    // Botón de Acción
                    Button(action: {
                        // Simulación de registro exitoso
                        dismiss() 
                    }) {
                        Text("Finalizar Registro")
                            .bold()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal, 35)
                    .padding(.top, 10)

                    // Botón para volver
                    Button("¿Ya tienes cuenta? Inicia sesión") {
                        dismiss()
                    }
                    .font(.footnote)
                    .foregroundColor(.gray)

                    Spacer()
                }
            }
            .navigationTitle("Registro")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    RegistroView()
}