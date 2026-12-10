import Foundation
import SwiftData

@MainActor
class AppContainer {
    static let shared = AppContainer()
    
    private let modelContainer: ModelContainer
    private let networkService: NetworkServiceProtocol
    private let databaseService: DatabaseServiceProtocol
    
    private init() {
        do {
            self.modelContainer = try ModelContainer(for: BookEntity.self)
        } catch {
            fatalError("Не удалось инициализировать SwiftData: \(error)")
        }
        
        self.networkService = NetworkService()
        self.databaseService = DatabaseService(context: modelContainer.mainContext)
    }
    
    func makeBookListViewModel() -> BookListViewModel {
        let repository = BookRepository(networkService: networkService, databaseService: databaseService)
        let useCase = FetchBooksUseCase(repository: repository)
        return BookListViewModel(fetchBooksUseCase: useCase, repository: repository)
    }
}
