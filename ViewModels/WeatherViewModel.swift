import Foundation

final class WeatherViewModel {

    var weatherList: [Weather] = []
    var onDataUpdated: (() -> Void)?

    let cities: [String] = [
        "Tel Aviv,IL",
        "Jerusalem,IL",
        "Haifa,IL",
        "Beersheba,IL",
        "London,UK",
        "Paris,FR",
        "Berlin,DE",
        "Rome,IT",
        "New York,US",
        "Los Angeles,US",
        "Tokyo,JP",
        "Seoul,KR"
    ]

    /// Fetches weather for all configured cities and caches the results for offline mode.
    func fetchWeatherForAllCities() {
        weatherList = []

        let group = DispatchGroup()

        for city in cities {
            group.enter()
            APIManager.shared.fetchWeather(for: city) { [weak self] result in
                if case .success(let weather) = result {
                    self?.weatherList.append(weather)
                }
                group.leave()
            }
        }

        group.notify(queue: .main) { [weak self] in
            guard let self = self else { return }

            self.weatherList.sort { $0.name < $1.name }
            DataStorage.shared.saveWeatherList(self.weatherList)

            self.onDataUpdated?()
        }
    }

    /// Loads cached weather list for offline mode.
    func loadOfflineWeatherList() {
        weatherList = DataStorage.shared.loadWeatherList()
        onDataUpdated?()
    }
}
