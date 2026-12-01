import UIKit
import FirebaseAuth

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene,
              let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
            return
        }

        let window = UIWindow(windowScene: windowScene)
        self.window = window
        // Existing navigation helpers access the app delegate's single window.
        appDelegate.window = window
        appDelegate.autoLogin()

        handleOpenURLContexts(connectionOptions.urlContexts)
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        handleOpenURLContexts(URLContexts)
    }

    private func handleOpenURLContexts(_ contexts: Set<UIOpenURLContext>) {
        for context in contexts {
            _ = Auth.auth().canHandle(context.url)
        }
    }
}
