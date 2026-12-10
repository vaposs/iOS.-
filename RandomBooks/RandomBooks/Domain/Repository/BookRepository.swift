import Foundation

protocol BookRepositoryProtocol {
    func fetchAndSaveRandomBooks() async throws -> [Book]
    func getLocalBooks() async throws -> [Book]
}

class BookRepository: BookRepositoryProtocol {
    private let networkService: NetworkServiceProtocol
    private let databaseService: DatabaseServiceProtocol
    
    init(networkService: NetworkServiceProtocol, databaseService: DatabaseServiceProtocol) {
        self.networkService = networkService
        self.databaseService = databaseService
    }
    
    func fetchAndSaveRandomBooks() async throws -> [Book] {
        let randomOffset = Int.random(in: 0..<5000)
        let response = try await networkService.fetchRandomBooks(limit: 20, offset: randomOffset)
        
        try await databaseService.saveBooks(response.docs)
        return try await databaseService.fetchAllBooks().map { $0.toDomain() }
    }
    
    func getLocalBooks() async throws -> [Book] {
        return try await databaseService.fetchAllBooks().map { $0.toDomain() }
    }
}
