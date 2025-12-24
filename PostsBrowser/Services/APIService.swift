import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
}

final class APIService {

    static let shared = APIService()
    private init() {}

    private let baseURL = "https://jsonplaceholder.typicode.com/posts"

    func fetchPosts(page: Int, limit: Int = 20) async throws -> [Post] {

        guard let url = URL(string: "\(baseURL)?_page=\(page)&_limit=\(limit)") else {
            throw APIError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw APIError.invalidResponse
        }

        do {
            return try JSONDecoder().decode([Post].self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
}
