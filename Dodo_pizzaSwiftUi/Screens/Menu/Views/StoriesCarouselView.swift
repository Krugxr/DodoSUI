import SwiftUI

struct StoriesCarouselView: View {

    let stories: [Story]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(stories) { story in
                    Image(story.image)
                        .resizable()
                        .scaledToFill()
                        .containerRelativeFrame(.horizontal, count: 7, span: 2, spacing: 0)
                        .aspectRatio(1, contentMode: .fit)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding(.horizontal, 16)
        }
    }
}
