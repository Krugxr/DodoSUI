import SwiftUI
@MainActor
final class ProductsViewModel: ObservableObject {

    @Published var products: [Product] = []
    @Published var isLoading = false
    @Published var error: Error?

    private let service: ProductsServiceProtocol

    init(service: ProductsServiceProtocol) {
        self.service = service
    }

    func loadProducts() async {
        isLoading = true

        do {
            products = try await service.fetchProducts()
        } catch {
            self.error = error
        }

        isLoading = false
    }
}
