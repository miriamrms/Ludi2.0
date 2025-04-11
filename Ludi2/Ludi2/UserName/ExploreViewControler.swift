//
//  ExploreViewControler.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 10/04/25.
//

import UIKit

class ExploreViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .blue // So it’s not just a blank screen
        title = "Mapa"
    }
}

#Preview {
    ExploreViewController()
}

class VisitViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .red
        title = "Sua Visita"
    }
}

class ProfileViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .green
        title = "Perfil"
    }
}
