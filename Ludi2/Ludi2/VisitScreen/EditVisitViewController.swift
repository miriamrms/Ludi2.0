//
//  EditVisitViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 25/04/25.
//

import UIKit

class EditVisitViewController: UIViewController {

    var visit: Visit? // ✅ Recebe a visita passada

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        title = "Editar Visita"

        if let visit = visit {
            // Agora você pode usar `visit` para configurar a tela
            print("Visit Date: \(visit.date)")
        }
    }
}
