import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CatViewModel()
    @State private var statusMessage: String = ""
    
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.blue.opacity(0.7), .purple.opacity(0.8)]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    VStack {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 80, height: 80)
                            .foregroundColor(.white)
                        
                        Text("Funky cars")
                            .font(.title).bold()
                            .foregroundColor(.white)
                        
                        Text("Meow-meow")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding(.top, 20)
                    
                    TextField("Set status of cat", text: $statusMessage)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                    
                    if viewModel.isLoading {
                        ProgressView().tint(.white)
                    } else {
                        LazyVGrid(columns: columns, spacing: 15) {
                            ForEach(viewModel.cats) { cat in
                                CatCardView(cat: cat)
                            }
                        }
                        .padding()
                    }
                }
            }
        }
        .onAppear {
            viewModel.loadCats() 
        }
    }
}

#Preview {
    ContentView()
}
