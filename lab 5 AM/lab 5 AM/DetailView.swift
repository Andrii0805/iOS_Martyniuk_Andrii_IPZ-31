import SwiftUI

struct DetailView: View {
    let item: APODItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                if item.mediaType == "image", let link = item.hdurl, let url = URL(string: link) {
                    AsyncImage(url: url) { phase in
                        if let image = phase.image {
                            image.resizable().scaledToFit()
                        } else if phase.error != nil {
                            Label("Не вдалося завантажити фото", systemImage: "photo")
                        } else {
                            ProgressView()
                        }
                    }
                    .frame(maxWidth: .infinity, minHeight: 200)
                }

                Text(item.title.withoutHTML).font(.title2).bold()
                Text(item.date).foregroundStyle(.secondary)

                if let text = item.explanation {
                    Text(text.withoutHTML)
                }
                if let author = item.copyright, !author.isEmpty {
                    Text("© \(author.withoutHTML)").font(.footnote)
                }
                if let link = item.permalink, let url = URL(string: link) {
                    Link("Відкрити на сайті NASA", destination: url)
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
