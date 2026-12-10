import Foundation

struct SearchResponseDto: Codable {
    let numFound: Int
    let docs: [BookDto]
}

struct BookDto: Codable {
    let key: String
    let title: String
    let authorName: [String]?
    let firstPublishYear: Int?
    let coverI: Int?
    

    enum CodingKeys: String, CodingKey {
        case key, title
        case authorName = "author_name"
        case firstPublishYear = "first_publish_year"
        case coverI = "cover_i"
    }
}
