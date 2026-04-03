import SwiftUI

// ESTRUCTURA PRINCIPAL: Define la pantalla de login
struct LoginView: View {
    
    // ======== PROPIEDADES @State (Almacenamiento de datos) ========
    // @State permite que las variables cambien y actualicen la interfaz automáticamente
    
    /// @State: Detecta cambios y refresca la vista cuando hay modificaciones
    /// private: Solo puede ser usada dentro de esta estructura
    @State private var email = ""        // Guarda el email que escribe el usuario
    @State private var password = ""     // Guarda la contraseña que escribe el usuario
    
    // ======== PROPIEDADES @State (Control de Navegación) ========
    @State private var irAMenuPrincipal = false  // Controla si navega al menú principal
    @State private var irARegistro = false       // Controla si navega a la pantalla de registro

    // ======== BODY: El contenido visual que se muestra ========
    var body: some View {
        // NavigationStack: Contenedor que maneja la navegación entre pantallas
        // Es como un gestor de pilas que controla qué pantalla mostrar
        NavigationStack {
            // VStack: Organiza elementos verticalmente (de arriba hacia abajo)
            // spacing: 20 = Deja 20 puntos de espacio entre cada elemento
            VStack(spacing: 20) {
                
                // ======== TÍTULO ========
                Text("Bienvenido")
                    .font(.largeTitle)          // Letra muy grande
                    .bold()                     // Texto en negrita
                    .padding(.bottom, 40)       // Agrega 40 puntos de espacio abajo

                // ======== SECCIÓN DE CAMPOS DE ENTRADA ========
                VStack(alignment: .leading) {   // alignment: .leading = alinea a la izquierda
                    
                    // --- ETIQUETA DE EMAIL ---
                    Text("Correo electrónico")
                        .font(.caption)              // Letra pequeña como nota al pie
                        .foregroundColor(.gray)     // Color gris para que sea más suave
                    
                    // --- CAMPO DE TEXTO PARA EMAIL ---
                    TextField("ejemplo@correo.com", text: $email)
                        // "texto..." = placeholder (texto de ejemplo que desaparece al escribir)
                        // $email = vinculación bidireccional (cambios en el campo afectan la variable)
                        .textFieldStyle(RoundedBorderTextFieldStyle())  // Bordes redondeados
                        .autocapitalization(.none)   // No capitaliza automáticamente (ej: emails)
                        .keyboardType(.emailAddress)  // Muestra teclado optimizado para emails
                    
                    // --- ETIQUETA DE CONTRASEÑA ---
                    Text("Contraseña")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(.top, 10)      // Agrega 10 puntos arriba
                    
                    // --- CAMPO DE CONTRASEÑA SEGURO ---
                    SecureField("********", text: $password)
                        // SecureField vs TextField: SecureField oculta los caracteres con puntos
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.top, 5)       // Pequeño espaciado superior
                }
                .padding(.horizontal)           // Agrega espacio izq y derecha (márgenes)

                // ======== BOTÓN INGRESAR ========
                Button(action: {
                    // "action" = código que se ejecuta cuando tocas el botón
                    
                    // Validación simple: Verifica que email y password NO estén vacíos
                    if !email.isEmpty && !password.isEmpty {
                        // Si tienen contenido, cambia a true para navegar
                        irAMenuPrincipal = true
                    }
                    // Si están vacíos, no hace nada (el botón no funciona)
                }) {
                    // Diseño del botón (lo que se ve)
                    Text("Ingresar")
                        .frame(maxWidth: .infinity)      // Botón ocupa todo el ancho disponible
                        .padding()                       // Espacio interno del botón
                        .background(Color.blue)          // Fondo azul
                        .foregroundColor(.white)         // Texto blanco
                        .cornerRadius(10)                // Las esquinas son redondeadas
                }
                .padding(.horizontal)           // Margen izquierdo y derecho del botón
                .padding(.top, 20)              // Margen superior del botón

                // ======== BOTÓN REGISTRAR ========
                Button(action: {
                    // Cuando tocas este botón, se activa la navegación a registro
                    irARegistro = true
                }) {
                    Text("¿No tienes cuenta? Registrate")
                        .font(.footnote)                // Letra pequeña
                        .foregroundColor(.blue)         // Texto azul (parece un enlace)
                }

                // ======== RUTAS DE NAVEGACIÓN (Destinos) ========
                // Estas líneas definen adónde ir cuando los booleanos cambian a true
                
                // Si irAMenuPrincipal = true, navega a MenuPrincipalView
                .navigationDestination(isPresented: $irAMenuPrincipal) {
                    MenuPrincipalView()
                }
                
                // Si irARegistro = true, navega a RegistroView
                .navigationDestination(isPresented: $irARegistro) {
                    RegistroView()
                }
            }
            .padding()  // Agrega espacio alrededor de todo el contenido
        }
    }
}

/// PREVIEW: Muestra una vista previa en Xcode para diseñar sin compilar
/// Esta función es solo para desarrollo y no aparece en la app final
#Preview {
    LoginView()
}