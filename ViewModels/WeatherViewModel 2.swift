//
//  WeatherViewModel 2.swift
//  WeatherApp1
//
//  Created by Ayham Shaq on 13/01/2026.
//


import Foundation

final class WeatherViewModel {

    var weatherList: [Weather] = []

    // Cities list
    let cities = ["Tel Aviv", "Jerusalem", "Haifa", "Beersheba"]

    // UI callback
    var onDataUpdated: (() -> Void)?

    func fetchWeatherForAllCities() {
        weatherList = []

        let group = DispatchGroup()

        for city in cities {
            group.enter()
            APIManager.shared.fetchWeather(for: city) { [weak self] weather in
                if let weather = weather {
                    self?.weatherList.append(weather)
                }
                group.leave()
            }
        }

        group.notify(queue: .main) { [weak self] in
            guard let self = self else { return }

            // ✅ Save list cache for offline mode
            DataStorage.shared.saveWeatherList(self.weatherList)

            self.onDataUpdated?()
        }
    }

    // ✅ Helper for offline loading (List Screen)
    func loadOfflineWeatherList() {
        weatherList = DataStorage.shared.loadWeatherList()
        onDataUpdated?()
    }
}
