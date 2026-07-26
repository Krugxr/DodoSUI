enum API {
    static let baseURL = "http://localhost:3001"
}

enum Endpoint {
    static let products = "\(API.baseURL)/products"
    static let banners = "\(API.baseURL)/banners"
    static let stories = "\(API.baseURL)/stories"
    static let categories = "\(API.baseURL)/categories"
}
