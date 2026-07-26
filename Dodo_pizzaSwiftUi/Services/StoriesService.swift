import Foundation

protocol StoriesServiceProtocol {
    func fetchStories() async throws -> [Story]
}

final class StoriesService: StoriesServiceProtocol {

    func fetchStories() async throws -> [Story] {
        guard let url = URL(string: Endpoint.stories) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode([Story].self, from: data)
    }
}
