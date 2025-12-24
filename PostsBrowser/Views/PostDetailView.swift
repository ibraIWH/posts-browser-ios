import SwiftUI

struct PostDetailView: View {

    let post: Post

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text(post.title.capitalized)
                    .font(.title2)
                    .fontWeight(.bold)

                Text(post.body)
                    .font(.body)

            }
            .padding()
        }
        .navigationTitle("Post")
        .navigationBarTitleDisplayMode(.inline)
    }
}
