import Foundation

struct CatImage: Codable, Identifiable {
    let id: String
    let url: String
    let width: Int?
    let height: Int?
}
