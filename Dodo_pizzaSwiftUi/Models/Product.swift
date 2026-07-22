import SwiftUI

struct Product: Decodable, Identifiable {
    let id = UUID()

    let name: String
    let detail: String
    let price: Int
    let oldPrice: Int
    let image: String
    let count: Int

    enum CodingKeys: String, CodingKey {
        case name
        case detail
        case price
        case oldPrice
        case image
        case count
    }
}
