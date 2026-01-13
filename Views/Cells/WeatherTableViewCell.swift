import UIKit

final class WeatherTableViewCell: UITableViewCell {

    @IBOutlet private weak var cityLabel: UILabel!
    @IBOutlet private weak var tempLabel: UILabel!
    @IBOutlet private weak var iconImageView: UIImageView!

    override func prepareForReuse() {
        super.prepareForReuse()
        cityLabel.text = nil
        tempLabel.text = nil
        iconImageView.image = nil
    }

    /// Configures the cell UI with weather data.
    func configure(with weather: Weather) {
        cityLabel.text = "\(weather.name) (\(weather.sys.country))"
        tempLabel.text = "\(Int(weather.main.temp))°C"

        guard let icon = weather.weather.first?.icon else { return }
        let urlString = "\(Constants.iconBaseURL)\(icon)@2x.png"
        iconImageView.setImage(from: urlString)
    }
}
