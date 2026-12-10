import Foundation
import SwiftData

protocol DatabaseServiceProtocol {
    func saveBooks(_ dtos: [BookDto]) async throws
    func fetchAllBooks() async throws -> [BookEntity]
}

@MainActor
class DatabaseService: DatabaseServiceProtocol {
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func saveBooks(_ dtos: [BookDto]) async throws {
        let descriptor = FetchDescriptor<BookEntity>()
        let existing = try context.fetch(descriptor)
        for item in existing {
            context.delete(item)
        }
        
        for dto in dtos {
            let authors = dto.authorName?.joined(separator: ", ") ?? "Неизвестный автор"
            let entity = BookEntity(
                key: dto.key,
                title: dto.title,
                authorName: authors,
                firstPublishYear: dto.firstPublishYear ?? 0,
                coverId: dto.coverI ?? 0
            )
            context.insert(entity)
        }
        try context.save()
        print("✅ [Database] Сохранено \(dtos.count) книг в SwiftData")
    }
    
    func fetchAllBooks() async throws -> [BookEntity] {
        let descriptor = FetchDescriptor<BookEntity>()
        let books = try context.fetch(descriptor)
        print("✅ [Database] Загружено из БД: \(books.count)")
        return books
    }
}
