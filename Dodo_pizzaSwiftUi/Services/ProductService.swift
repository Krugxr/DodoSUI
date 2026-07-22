import SwiftUI

protocol ProductsServiceProtocol {
    func fetchProducts() async throws -> [Product]
}

final class ProductsService: ProductsServiceProtocol {

    func fetchProducts() async throws -> [Product] {
        guard let url = URL(string: Endpoint.products) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode([Product].self, from: data)
    }
}
