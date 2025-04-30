//
//  MainTabBarController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 11/04/25.
//

import UIKit

class MainTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.tabBar.backgroundColor =  UIColor(named: "Green1") ?? .white
        self.tabBar.tintColor =  UIColor(named: "Green5") ?? .black


        let exploreVC = ExploreViewController()
        let visitVC = VisitScreenViewController()
        let profileVC = ProfileViewController()

        exploreVC.tabBarItem = UITabBarItem(title: "Mapa", image: UIImage(systemName: "map"), tag: 0)
        visitVC.tabBarItem = UITabBarItem(title: "Visitar", image: UIImage(systemName: "figure.and.child.holdinghands"), tag: 1)
        profileVC.tabBarItem = UITabBarItem(title: "Perfil", image: UIImage(systemName: "person.crop.circle"), tag: 2)

        let controllers = [exploreVC, visitVC, profileVC].map {
            UINavigationController(rootViewController: $0)
        }

        self.viewControllers = controllers
        self.selectedIndex = 0
    }
}
