import Foundation

class FetchBooksUseCase {
    private let repository: BookRepositoryProtocol
    
    init(repository: BookRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [Book] {
        return try await repository.fetchAndSaveRandomBooks()
    }
}
