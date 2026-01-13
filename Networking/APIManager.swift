import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case statusCode(Int)
    case noData
    case decodingFailed(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."
        case .requestFailed(let error):
            return "Network request failed: \(error.localizedDescription)"
        case .invalidResponse:
            return "Invalid server response."
        case .statusCode(let code):
            return "Server returned status code \(code)."
        case .noData:
            return "No data received from server."
        case .decodingFailed(let error):
            return "Failed to decode response: \(error.localizedDescription)"
        }
    }
}

final class APIManager {

    static let shared = APIManager()
    private init() {}

    private let apiKey = "a535714da52dcf17cd140a70bec7e7e8"
    private let baseURL = Constants.openWeatherBaseURL

    /// Fetches current weather for a given city string (e.g., "Tel Aviv,IL").
    func fetchWeather(for city: String, completion: @escaping (Result<Weather, APIError>) -> Void) {
        let cityQuery = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city
        let urlString = "\(baseURL)?q=\(cityQuery)&appid=\(apiKey)&units=metric"

        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(.requestFailed(error)))
                return
            }

            guard let http = response as? HTTPURLResponse else {
                completion(.failure(.invalidResponse))
                return
            }

            guard (200...299).contains(http.statusCode) else {
                completion(.failure(.statusCode(http.statusCode)))
                return
            }

            guard let data = data else {
                completion(.failure(.noData))
                return
            }

            do {
                let weather = try JSONDecoder().decode(Weather.self, from: data)
                completion(.success(weather))
            } catch {
                completion(.failure(.decodingFailed(error)))
            }
        }.resume()
    }
}
