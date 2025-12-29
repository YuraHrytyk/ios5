import SwiftUI

struct CatCardView: View {
    let cat: CatImage
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: cat.url)) { image in
                image.resizable().aspectRatio(contentMode: .fill)
            } placeholder: {
                ProgressView()
            }
            .frame(height: 150)
            .cornerRadius(12)
            
            Text("ID: \(cat.id.prefix(6))")
                .font(.caption).foregroundColor(.secondary)
        }
        .padding(8)
        .background(Color.white.opacity(0.8))
        .cornerRadius(15)
    }
}
