import Foundation

@MainActor
final class PostListViewModel: ObservableObject {

    @Published var posts: [Post] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private var currentPage = 1
    private let limit = 20
    private var canLoadMore = true

    func loadInitialPosts() async {
        posts = []
        currentPage = 1
        canLoadMore = true
        await loadMorePosts()
    }

    func loadMorePosts() async {
        guard !isLoading, canLoadMore else { return }

        isLoading = true
        errorMessage = nil

        do {
            let newPosts = try await APIService.shared.fetchPosts(
                page: currentPage,
                limit: limit
            )

            if newPosts.isEmpty {
                canLoadMore = false
            } else {
                posts.append(contentsOf: newPosts)
                currentPage += 1
            }

        } catch {
            errorMessage = "Failed to load posts. Please try again."
        }

        isLoading = false
    }
}
