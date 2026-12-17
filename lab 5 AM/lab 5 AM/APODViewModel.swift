import Foundation

@MainActor
final class APODViewModel: ObservableObject {
    @Published var items: [APODItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedDate: Date?

    private let service = APODService()

    func select(date: Date?) async {
        selectedDate = date
        items = []
        await load()
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        do {
            if let date = selectedDate {
                items = try await service.fetch(date: date)
                if items.isEmpty {
                    errorMessage = "За цю дату фото немає"
                }
            } else {
                items = try await service.fetchLatest()
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}

extension String {
    var withoutHTML: String {
        replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
            .replacingOccurrences(of: "&nbsp;", with: " ")
            .replacingOccurrences(of: "&#8217;", with: "’")
            .replacingOccurrences(of: "&amp;", with: "&")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
