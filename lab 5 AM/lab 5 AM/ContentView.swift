import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = APODViewModel()
    @State private var showCalendar = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.items.isEmpty {
                    ProgressView("Завантаження...")
                } else if let message = viewModel.errorMessage, viewModel.items.isEmpty {
                    VStack(spacing: 12) {
                        Text(message).multilineTextAlignment(.center)
                        Button("Спробувати ще раз") {
                            Task { await viewModel.load() }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                } else {
                    List(viewModel.items) { item in
                        NavigationLink {
                            DetailView(item: item)
                        } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.title.withoutHTML).font(.headline)
                                Text(item.date).font(.subheadline).foregroundStyle(.secondary)
                            }
                        }
                    }
                    .refreshable { await viewModel.load() }
                }
            }
            .navigationTitle("Фото дня NASA")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showCalendar = true
                    } label: {
                        Image(systemName: "calendar")
                    }
                    .accessibilityLabel("Обрати дату")
                }
            }
            .sheet(isPresented: $showCalendar) {
                CalendarView(startDate: viewModel.selectedDate ?? Date()) { date in
                    Task { await viewModel.select(date: date) }
                }
            }
        }
        .task { await viewModel.load() }
    }
}
