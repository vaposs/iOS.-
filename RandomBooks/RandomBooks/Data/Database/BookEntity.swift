import Foundation
import SwiftData

@Model
final class BookEntity {
    @Attribute(.unique) var key: String
    var title: String
    var authorName: String
    var firstPublishYear: Int
    var coverId: Int
    
    init(key: String, title: String, authorName: String, firstPublishYear: Int, coverId: Int) {
        self.key = key
        self.title = title
        self.authorName = authorName
        self.firstPublishYear = firstPublishYear
        self.coverId = coverId
    }
}
