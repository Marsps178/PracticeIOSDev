
import SwiftUI

struct MenuPrincipalView: View {
    // Datos de prueba (Mock Data)
    let libros = [
        Libro(titulo: "Harry Potter y la Piedra Filosofal", anio: "1997", descripcion: "Harry descubre que es un mago y comienza su aventura en Hogwarts...", imagen: "portad"),
        Libro(titulo: "Harry Potter y la Cámara Secreta", anio: "1998", descripcion: "Un elfo doméstico advierte a Harry de un gran peligro...", imagen: "logo_cibertec"), // Ejemplo con otro asset
        Libro(titulo: "Harry Potter y el Prisionero de Azkaban", anio: "1999", descripcion: "Un peligroso asesino escapa de la prisión de magos...", imagen: "portad")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    Text("Mi Biblioteca")
                        .font(.system(size: 34, weight: .bold))
                        .padding(.horizontal)
                    
                    // Lista de libros
                    ForEach(libros) { libro in
                        NavigationLink(destination: DetalleLibroView(libro: libro)) {
                            TarjetaLibro(libro: libro)
                        }
                        .buttonStyle(PlainButtonStyle()) // Quita el color azul de enlace
                    }
                }
                .padding(.vertical)
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// COMPONENTE: La "Fila" o Tarjeta del libro
struct TarjetaLibro: View {
    let libro: Libro
    
    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            Image(libro.imagen)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 110)
                .cornerRadius(8)
                .shadow(radius: 3)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(libro.titulo)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(libro.anio)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text(libro.descripcion)
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(3) // Aquí aplicamos los puntos suspensivos (...)
                    .multilineTextAlignment(.leading)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.caption)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .padding(.horizontal)
    }
}