import Foundation
import Network

final class NetworkChecker {

    static let shared = NetworkChecker()

    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkCheckerQueue")
    private var isConnected: Bool = false

    private init() {
        monitor.pathUpdateHandler = { [weak self] path in
            self?.isConnected = (path.status == .satisfied)
        }
        monitor.start(queue: queue)
    }

    /// Returns the latest known connectivity state.
    func isConnectedToInternet() -> Bool {
        return isConnected
    }
}
