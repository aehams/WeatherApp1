import Foundation

final class DataStorage {

    static let shared = DataStorage()
    private init() {}

    private let defaults = UserDefaults.standard
    private let lastWeatherKey = "lastWeather"
    private let weatherListKey = "cachedWeatherList"

    /// Saves the last opened city's weather (Details screen).
    func saveLastWeather(_ weather: Weather) {
        do {
            let data = try JSONEncoder().encode(weather)
            defaults.set(data, forKey: lastWeatherKey)
        } catch {
            print("DataStorage: Failed to save last weather. \(error)")
        }
    }

    /// Loads the last opened city's weather (Details screen).
    func loadLastWeather() -> Weather? {
        guard let data = defaults.data(forKey: lastWeatherKey) else { return nil }
        do {
            return try JSONDecoder().decode(Weather.self, from: data)
        } catch {
            print("DataStorage: Failed to load last weather. \(error)")
            return nil
        }
    }

    /// Saves the weather list cache (List screen).
    func saveWeatherList(_ list: [Weather]) {
        do {
            let data = try JSONEncoder().encode(list)
            defaults.set(data, forKey: weatherListKey)
        } catch {
            print("DataStorage: Failed to save weather list. \(error)")
        }
    }

    /// Loads the weather list cache (List screen).
    func loadWeatherList() -> [Weather] {
        guard let data = defaults.data(forKey: weatherListKey) else { return [] }
        do {
            return try JSONDecoder().decode([Weather].self, from: data)
        } catch {
            print("DataStorage: Failed to load weather list. \(error)")
            return []
        }
    }
}
