import Foundation

struct APODItem: Codable, Identifiable {
    let date: String
    let title: String
    let mediaType: String
    let explanation: String?
    let copyright: String?
    let hdurl: String?
    let permalink: String?

    var id: String { date }

    enum CodingKeys: String, CodingKey {
        case date, title, explanation, copyright, hdurl, permalink
        case mediaType = "media_type"
    }
}
