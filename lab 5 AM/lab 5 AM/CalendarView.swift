import SwiftUI

struct CalendarView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var date: Date
    let onSelect: (Date?) -> Void

    init(startDate: Date, onSelect: @escaping (Date?) -> Void) {
        _date = State(initialValue: startDate)
        self.onSelect = onSelect
    }

    private var firstDate: Date {
        Calendar(identifier: .gregorian)
            .date(from: DateComponents(year: 1995, month: 6, day: 16))!
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    DatePicker("Дата", selection: $date, in: firstDate...Date(),
                               displayedComponents: .date)
                        .datePickerStyle(.graphical)

                    Button("Показати фото") {
                        onSelect(date)
                        dismiss()
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Останні фото") {
                        onSelect(nil)
                        dismiss()
                    }
                }
                .padding()
            }
            .navigationTitle("Оберіть дату")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Закрити") { dismiss() }
                }
            }
        }
    }
}
