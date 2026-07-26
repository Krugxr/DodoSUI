import Foundation

protocol CategoriesServiceProtocol {
    func fetchCategories() async throws -> [Category]
}

final class CategoriesService: CategoriesServiceProtocol {

    func fetchCategories() async throws -> [Category] {
        guard let url = URL(string: Endpoint.categories) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode([Category].self, from: data)
    }
}
