import Foundation

extension BookDto {
    func toDomain() -> Book {
        let coverURL = coverI != nil ? URL(string: "https://covers.openlibrary.org/b/id/\(coverI!)-M.jpg") : nil
        return Book(
            key: key,
            title: title,
            authors: authorName?.joined(separator: ", ") ?? "Неизвестный автор",
            year: firstPublishYear ?? 0,
            coverUrl: coverURL
        )
    }
}

extension BookEntity {
    func toDomain() -> Book {
        let coverURL = coverId > 0 ? URL(string: "https://covers.openlibrary.org/b/id/\(coverId)-M.jpg") : nil
        return Book(
            key: key,
            title: title,
            authors: authorName,
            year: firstPublishYear,
            coverUrl: coverURL
        )
    }
}
