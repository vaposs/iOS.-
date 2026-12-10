import SwiftUI

struct BookListView: View {
    @StateObject private var viewModel = AppContainer.shared.makeBookListViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.books.isEmpty {
                    ProgressView("Загрузка...")
                } else if viewModel.books.isEmpty {
                    Text("Нажмите 'Обновить', чтобы загрузить книги")
                        .foregroundColor(.secondary)
                } else {
                    List(viewModel.books) { book in
                        BookRow(book: book)
                    }
                }
            }
            .navigationTitle("Случайные книги")
            .toolbar {
                Button(action: {
                    Task { await viewModel.refresh() }
                }) {
                    Image(systemName: "arrow.clockwise")
                }
            }
            .alert("Ошибка", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("ОК") { viewModel.errorMessage = nil }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
            .task {
                await viewModel.loadFromDatabase()
            }
        }
    }
}

struct BookRow: View {
    let book: BookViewData
    
    var body: some View {
        HStack(spacing: 16) {
            AsyncImage(url: book.coverUrl) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 60, height: 90)
            .cornerRadius(8)
            .clipped()
            
            VStack(alignment: .leading, spacing: 4) {
                Text(book.title).font(.headline).lineLimit(2)
                Text(book.authorsText).font(.subheadline).foregroundColor(.secondary)
                Text(book.yearText).font(.caption).foregroundColor(.gray)
            }
        }
        .padding(.vertical, 4)
    }
}
