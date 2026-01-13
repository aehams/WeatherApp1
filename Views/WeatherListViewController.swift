import UIKit

final class WeatherListViewController: UIViewController,
                                       UITableViewDataSource,
                                       UITableViewDelegate,
                                       UISearchResultsUpdating {

    @IBOutlet private weak var tableView: UITableView!

    private let viewModel = WeatherViewModel()
    private let activityIndicator = UIActivityIndicatorView(style: .large)

    private let searchController = UISearchController(searchResultsController: nil)
    private var filteredList: [Weather] = []

    private var isSearching: Bool {
        let text = searchController.searchBar.text ?? ""
        return !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Weather"

        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80

        activityIndicator.center = view.center
        activityIndicator.hidesWhenStopped = true
        view.addSubview(activityIndicator)

        setupSearch()

        viewModel.onDataUpdated = { [weak self] in
            DispatchQueue.main.async {
                self?.activityIndicator.stopAnimating()
                self?.applySearchAndReload()
            }
        }

        loadData()
    }

    private func setupSearch() {
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search city or country code (e.g. IL, US)"
        searchController.searchBar.autocapitalizationType = .none
        searchController.searchBar.keyboardType = .asciiCapable

        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
    }

    private func loadData() {
        activityIndicator.startAnimating()

        if NetworkChecker.shared.isConnectedToInternet() {
            viewModel.fetchWeatherForAllCities()
        } else {
            viewModel.loadOfflineWeatherList()
            activityIndicator.stopAnimating()

            let message = viewModel.weatherList.isEmpty
                ? "No internet connection and no cached data available."
                : "No internet connection. Showing last cached data."
            showAlert(title: "Offline", message: message)

            applySearchAndReload()
        }
    }

    private func applySearchAndReload() {
        if isSearching {
            let query = (searchController.searchBar.text ?? "")
                .trimmingCharacters(in: .whitespacesAndNewlines)
                .lowercased()

            filteredList = viewModel.weatherList.filter { weather in
                let city = weather.name.lowercased()
                let country = weather.sys.country.lowercased()
                return city.contains(query) || country.contains(query) || "\(city),\(country)".contains(query)
            }
        } else {
            filteredList = []
        }

        tableView.reloadData()
    }

    func updateSearchResults(for searchController: UISearchController) {
        applySearchAndReload()
    }

    private func showAlert(title: String, message: String) {
        guard isViewLoaded, view.window != nil, presentedViewController == nil else { return }
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // MARK: - UITableViewDataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        isSearching ? filteredList.count : viewModel.weatherList.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "WeatherCell",
            for: indexPath
        ) as? WeatherTableViewCell else {
            return UITableViewCell()
        }

        let weather = isSearching ? filteredList[indexPath.row] : viewModel.weatherList[indexPath.row]
        cell.configure(with: weather)
        return cell
    }

    // MARK: - UITableViewDelegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let detailVC = storyboard.instantiateViewController(
            withIdentifier: "WeatherDetailViewController"
        ) as? WeatherDetailViewController else {
            return
        }

        let selected = isSearching ? filteredList[indexPath.row] : viewModel.weatherList[indexPath.row]
        let detailVM = WeatherDetailViewModel()
        detailVM.weather = selected
        detailVC.viewModel = detailVM

        navigationController?.pushViewController(detailVC, animated: true)
    }
}
