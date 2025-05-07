//
//  SceneDelegate.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 27/03/25.
//


import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate, UNUserNotificationCenterDelegate {

    var window: UIWindow?
    var onboardingPages: [OnboardingPage] = [
        OnboardingPage(title: "Ludi: Seu Guia no\nParque", imageName: "FamilyOnboarding", imageAltText: "Ilustração de duas pessoas adultas e uma criança sorrindo sentadas no chão, abraçadas.", message: "O Ludi foi criado para tornar as visitas ao Parque da Jaqueira mais divertidas e tranquilas para crianças autistas.", nextPageIdentifier: "map"),
        OnboardingPage(title: "Explore o Parque da Jaqueira com o Ludi", imageName: "ParkOnboarding", imageAltText: "Mapa colorido do Parque da Jaqueira com ícones interativos representando áreas de brincar, descansar e explorar.", message: "Descubra os melhores locais para explorar, brincar e descansar através do nosso mapa interativo.", nextPageIdentifier: "visit"),
        OnboardingPage(title: "Personalize a sua Visita", imageName: "PersonaliseOnboarding", imageAltText: "Ilustração com calendário de visitas e ícones de sol, frutas e itens de higiene.", message: "Crie uma visita personalizada para cada dia. É possível verificar a previsão do tempo, obter dicas de alimentação e higiene e montar um checklist personalizado.", nextPageIdentifier: "preferencias"),
        OnboardingPage(title: "Comece a Explorar!", imageName: "KidsOnboarding", imageAltText: "Ilustração de duas crianças brincando em um balanço, sorrindo.", message: "Podemos começar a aventura? Siga em frente para organizar seus passeios.", nextPageIdentifier: "fim")
    ]

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        UNUserNotificationCenter.current().delegate = self

        window = UIWindow(windowScene: windowScene)

        // Create the first onboarding screen
        let firstViewModel = OnboardingViewModel(
            page: onboardingPages[0],
            currentPage: 0,
            totalPages: onboardingPages.count
        )

        let onboardingDidFinished = UserDefaults.standard.bool(forKey: "onboardingDidFinished")
        
        let firstVC = OnboardingViewController(viewModel: firstViewModel)
        
        let onboardingNavigationController = UINavigationController(rootViewController: firstVC)
        
        let mainNavigationController = MainTabBarController()

        // Set root view controller immediately to avoid black screen
        if onboardingDidFinished{
            window?.rootViewController = mainNavigationController
        }
        else{
            window?.rootViewController = onboardingNavigationController
        }
        
        window?.makeKeyAndVisible()
        
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                print("Permissão para notificações concedida")
            } else {
                print("Permissão para notificações negada")
            }

            if let error = error {
                print("Erro ao solicitar permissão: \(error.localizedDescription)")
            }
        }


        // Handle navigation between onboarding pages
        firstVC.onNext = { [weak self] identifier in
            guard let self = self else { return }
            guard let currentIndex = self.onboardingPages.firstIndex(where: { $0.nextPageIdentifier == identifier }) else { return }

            let nextIndex = currentIndex + 1
            if nextIndex < self.onboardingPages.count {
                let nextPage = self.onboardingPages[nextIndex]
                let nextVM = OnboardingViewModel(page: nextPage, currentPage: nextIndex, totalPages: self.onboardingPages.count)
                let nextVC = OnboardingViewController(viewModel: nextVM)
                nextVC.onNext = firstVC.onNext
                onboardingNavigationController.pushViewController(nextVC, animated: false)
            } else {
                print("✅ Fim do onboarding. Vá para UsernameViewController.")
                let usernameVC = UsernameViewController()

                onboardingNavigationController.setViewControllers([usernameVC], animated: false)
                
                usernameVC.onFinish = { [weak self] in
                    let mainTabBar = MainTabBarController()
                    self?.window?.rootViewController = mainTabBar
                    self?.window?.makeKeyAndVisible()
                }
            }
        }
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                   willPresent notification: UNNotification,
                                   withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
           completionHandler([.banner, .sound])
       }
}
