import Foundation

protocol NetworkServiceProtocol {
    func fetchRandomBooks(limit: Int, offset: Int) async throws -> SearchResponseDto
}

class NetworkService: NetworkServiceProtocol {
    func fetchRandomBooks(limit: Int, offset: Int) async throws -> SearchResponseDto {
        var components = URLComponents(string: "https://openlibrary.org/search.json")!
        components.queryItems = [
            URLQueryItem(name: "q", value: "subject:fiction"),
            URLQueryItem(name: "limit", value: "\(limit)"),
            URLQueryItem(name: "offset", value: "\(offset)"),
            URLQueryItem(name: "fields", value: "key,title,author_name,first_publish_year,cover_i")
        ]
        
        var request = URLRequest(url: components.url!)
        request.setValue("RandomBooksApp/1.0 (student@example.com)", forHTTPHeaderField: "User-Agent")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        let decoded = try JSONDecoder().decode(SearchResponseDto.self, from: data)
        print("✅ [Network] Успешно получено \(decoded.docs.count) книг")
        return decoded
    }
}
