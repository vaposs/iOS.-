import Foundation

struct BookViewData: Identifiable {
    let id: String
    let title: String
    let authorsText: String
    let yearText: String
    let coverUrl: URL?
}

extension Book {
    func toViewData() -> BookViewData {
        return BookViewData(
            id: key,
            title: title,
            authorsText: authors,
            yearText: year > 0 ? "\(year) г." : "Год неизвестен",
            coverUrl: coverUrl
        )
    }
}
