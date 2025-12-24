import SwiftUI

struct PostListView: View {

    @StateObject private var viewModel = PostListViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.posts.isEmpty {
                    loadingView
                } else if let error = viewModel.errorMessage {
                    errorView(message: error)
                } else if viewModel.posts.isEmpty {
                    emptyView
                } else {
                    listView
                }
            }
            .navigationTitle("Posts")
            .task {
                await viewModel.loadInitialPosts()
            }
        }
    }

    // MARK: - List View
    private var listView: some View {
        List {
            ForEach(viewModel.posts) { post in
                NavigationLink {
                    PostDetailView(post: post)
                } label: {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(post.title.capitalized)
                            .font(.headline)

                        Text(post.body)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(2)
                    }
                    .padding(.vertical, 6)
                }
                .onAppear {
                    if post.id == viewModel.posts.last?.id {
                        Task {
                            await viewModel.loadMorePosts()
                        }
                    }
                }
            }

            if viewModel.isLoading {
                loadingRow
            }
        }
        .listStyle(.plain)
    }

    // MARK: - Loading Views
    private var loadingView: some View {
        ProgressView("Loading posts...")
    }

    private var loadingRow: some View {
        HStack {
            Spacer()
            ProgressView()
            Spacer()
        }
    }

    // MARK: - Error View
    private func errorView(message: String) -> some View {
        VStack(spacing: 12) {
            Text(message)
                .foregroundColor(.red)

            Button("Retry") {
                Task {
                    await viewModel.loadInitialPosts()
                }
            }
        }
        .padding()
    }

    // MARK: - Empty View
    private var emptyView: some View {
        VStack(spacing: 12) {
            Image(systemName: "tray")
                .font(.largeTitle)
                .foregroundColor(.secondary)

            Text("No posts found")
                .font(.headline)

            Text("Please try again later.")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}
