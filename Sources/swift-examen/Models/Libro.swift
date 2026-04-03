import Foundation

struct Libro: Identifiable {
    let id = UUID()
    let titulo: String
    let anio: String
    let descripcion: String
    let imagen: String
}
