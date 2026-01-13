import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = scene as? UIWindowScene else { return }

        let storyboard = UIStoryboard(name: "Main", bundle: nil)

        guard let listVC = storyboard.instantiateViewController(
            withIdentifier: "WeatherListViewController"
        ) as? WeatherListViewController else {
            assertionFailure("Storyboard setup error: WeatherListViewController ID or class is incorrect.")
            return
        }

        let navController = UINavigationController(rootViewController: listVC)

        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = navController
        window.makeKeyAndVisible()
        self.window = window
    }
}
