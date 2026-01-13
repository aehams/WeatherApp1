import Foundation

struct Weather: Codable {
    let name: String
    let main: Main
    let weather: [WeatherInfo]
    let wind: Wind
    let sys: Sys 
}
