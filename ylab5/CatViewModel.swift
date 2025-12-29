import SwiftUI
import Combine

class CatViewModel: ObservableObject {
    @Published var cats: [CatImage] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    private let service = CatAPIService()
    
    func loadCats() {
        isLoading = true
        errorMessage = nil
        
        service.fetchCats { [weak self] result in
            self?.isLoading = false
            switch result {
            case .success(let fetchedCats):
                self?.cats = fetchedCats
            case .failure(let error):
                self?.errorMessage = error.localizedDescription
            }
        }
    }
}
