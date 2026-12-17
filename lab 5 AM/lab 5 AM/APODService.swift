import Foundation

enum APIError: LocalizedError {
    case badURL
    case badStatus(Int)

    var errorDescription: String? {
        switch self {
        case .badURL: return "Неправильна адреса запиту"
        case .badStatus(let code): return "Сервер повернув помилку \(code)"
        }
    }
}

struct APODService {
    private let baseURL = "https://science.nasa.gov/wp-json/wp/v2/apod-basic"

    func fetch(date: Date) async throws -> [APODItem] {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.dateFormat = "yyMMdd"
        let day = formatter.string(from: date)

        var components = URLComponents(string: baseURL)
        components?.queryItems = [
            URLQueryItem(name: "date_from", value: day),
            URLQueryItem(name: "date_to", value: day)
        ]
        guard let url = components?.url else { throw APIError.badURL }

        let (data, response) = try await URLSession.shared.data(from: url)
        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw APIError.badStatus(http.statusCode)
        }
        return try JSONDecoder().decode([APODItem].self, from: data)
    }

    func fetchLatest(count: Int = 20) async throws -> [APODItem] {
        var components = URLComponents(string: baseURL)
        components?.queryItems = [URLQueryItem(name: "per_page", value: String(count))]
        guard let url = components?.url else { throw APIError.badURL }

        let (data, response) = try await URLSession.shared.data(from: url)
        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw APIError.badStatus(http.statusCode)
        }
        return try JSONDecoder().decode([APODItem].self, from: data)
    }
}
