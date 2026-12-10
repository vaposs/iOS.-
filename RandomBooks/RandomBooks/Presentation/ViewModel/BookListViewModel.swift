import Foundation
import SwiftUI
import SwiftData
import Combine

@MainActor
class BookListViewModel: ObservableObject {
    @Published var books: [BookViewData] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let fetchBooksUseCase: FetchBooksUseCase
    private let repository: BookRepositoryProtocol
    
    init(fetchBooksUseCase: FetchBooksUseCase, repository: BookRepositoryProtocol) {
        self.fetchBooksUseCase = fetchBooksUseCase
        self.repository = repository
    }
    
    func loadFromDatabase() async {
        isLoading = true
        do {
            let domainBooks = try await repository.getLocalBooks()
            self.books = domainBooks.map { $0.toViewData() }
        } catch {
            self.errorMessage = "Ошибка БД: \(error.localizedDescription)"
        }
        isLoading = false
    }
    
    func refresh() async {
        isLoading = true
        errorMessage = nil
        do {
            let domainBooks = try await fetchBooksUseCase.execute()
            self.books = domainBooks.map { $0.toViewData() }
        } catch {
            self.errorMessage = "Ошибка сети: \(error.localizedDescription)"
        }
        isLoading = false
    }
}
