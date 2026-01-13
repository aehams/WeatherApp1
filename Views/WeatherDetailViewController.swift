import UIKit

final class WeatherDetailViewController: UIViewController {

    var viewModel: WeatherDetailViewModel?

    @IBOutlet private weak var cityLabel: UILabel?
    @IBOutlet private weak var tempLabel: UILabel?
    @IBOutlet private weak var descriptionLabel: UILabel?
    @IBOutlet private weak var updatedLabel: UILabel?
    @IBOutlet private weak var minMaxLabel: UILabel?
    @IBOutlet private weak var windLabel: UILabel?
    @IBOutlet private weak var humidityLabel: UILabel?
    @IBOutlet private weak var iconImageView: UIImageView?
    @IBOutlet private weak var refreshButton: UIButton?

    private let activityIndicator = UIActivityIndicatorView(style: .medium)
    private var shouldShowOfflineAlert = false
    private var shouldShowNoDataAlert = false

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Details"

        activityIndicator.center = view.center
        activityIndicator.hidesWhenStopped = true
        view.addSubview(activityIndicator)

        setupRefreshButtonStyle()

        if !NetworkChecker.shared.isConnectedToInternet() {
            viewModel?.loadOfflineWeather()
            shouldShowOfflineAlert = true
        }

        displayWeather()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        if shouldShowOfflineAlert {
            shouldShowOfflineAlert = false
            showAlert(title: "Offline", message: "No internet connection. Showing last saved data.")
        }

        if shouldShowNoDataAlert {
            shouldShowNoDataAlert = false
            showAlert(title: "No Data", message: "No weather data available.")
        }
    }

    private func setupRefreshButtonStyle() {
        guard let button = refreshButton else { return }

        if #available(iOS 15.0, *) {
            var config = UIButton.Configuration.filled()
            config.title = "Refresh"
            config.baseBackgroundColor = .systemBlue
            config.baseForegroundColor = .white
            config.cornerStyle = .medium
            config.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 14, bottom: 10, trailing: 14)
            button.configuration = config
        } else {
            button.layer.cornerRadius = 12
            button.contentEdgeInsets = UIEdgeInsets(top: 10, left: 14, bottom: 10, right: 14)
        }
    }

    @IBAction private func refreshTapped(_ sender: UIButton) {
        guard let city = viewModel?.weather?.name else { return }

        sender.isEnabled = false
        activityIndicator.startAnimating()

        APIManager.shared.fetchWeather(for: city) { [weak self] result in
            DispatchQueue.main.async {
                self?.activityIndicator.stopAnimating()
                sender.isEnabled = true

                switch result {
                case .success(let weather):
                    self?.viewModel?.weather = weather
                    self?.displayWeather()
                case .failure(let error):
                    self?.showAlert(title: "Error", message: error.localizedDescription)
                }
            }
        }
    }

    private func displayWeather() {
        guard let weather = viewModel?.weather else {
            shouldShowNoDataAlert = true
            return
        }

        cityLabel?.text = "\(weather.name) (\(weather.sys.country))"
        tempLabel?.text = "\(Int(weather.main.temp))°C"
        descriptionLabel?.text = weather.weather.first?.description.capitalized

        minMaxLabel?.text = "Min \(Int(weather.main.temp_min))° • Max \(Int(weather.main.temp_max))°"
        windLabel?.text = "Wind \(String(format: "%.1f", weather.wind.speed)) m/s"
        humidityLabel?.text = "Humidity \(weather.main.humidity)%"

        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        updatedLabel?.text = "Updated: \(formatter.string(from: Date()))"

        if let icon = weather.weather.first?.icon {
            let urlString = "\(Constants.iconBaseURL)\(icon)@2x.png"
            iconImageView?.setImage(from: urlString)
        }
    }

    private func showAlert(title: String, message: String) {
        guard isViewLoaded, view.window != nil, presentedViewController == nil else { return }
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
