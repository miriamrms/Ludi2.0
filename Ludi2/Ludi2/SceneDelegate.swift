//
//  SceneDelegate.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 27/03/25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = (scene as? UIWindowScene) else { return }

        let window = UIWindow(windowScene: windowScene)

        // Tela inicial
        let onboardingPage = OnboardingPage(
            title: "Ludi: Seu Guia no\nParque",
            imageName: "familia",
            message: "O Ludi foi criado para tornar as visitas ao Parque da Jaqueira mais divertidas...",
            nextPageIdentifier: "map"
        )

        let introVC = OnboardingViewController(viewModel: OnboardingViewModel(page: onboardingPage))
        let navigationController = UINavigationController(rootViewController: introVC)

        introVC.onNext = { nextIdentifier in
            // Aqui você trata o push para a próxima tela
        }

        window.rootViewController = navigationController
        self.window = window
        window.makeKeyAndVisible()
    }


}

