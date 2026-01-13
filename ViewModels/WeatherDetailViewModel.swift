import Foundation

final class WeatherDetailViewModel {

    var weather: Weather? {
        didSet {
            if let weather = weather {
                DataStorage.shared.saveLastWeather(weather)
            }
        }
    }

    /// Loads last saved weather for offline mode.
    func loadOfflineWeather() {
        weather = DataStorage.shared.loadLastWeather()
    }
}
