struct DetalleLibroView: View {
    let libro: Libro
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Image(libro.imagen)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .cornerRadius(15)
                    .shadow(radius: 10)
                
                VStack(alignment: .leading, spacing: 10) {
                    Text(libro.titulo)
                        .font(.largeTitle)
                        .bold()
                    
                    Text("Publicado en: \(libro.anio)")
                        .font(.headline)
                        .foregroundColor(.blue)
                    
                    Divider()
                    
                    Text("Sinopsis")
                        .font(.title3)
                        .bold()
                    
                    Text(libro.descripcion)
                        .font(.body)
                        .lineSpacing(5)
                }
                .padding()
            }
        }
        .navigationTitle("Detalles")
        .navigationBarBackButtonHidden(false)
    }
}