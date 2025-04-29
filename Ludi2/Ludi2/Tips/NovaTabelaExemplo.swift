//
//  NovaTabelaExemplo.swift
//  Ludi2
//
//  Created by Miriam Mendes on 28/04/25.
//

import Foundation
import UIKit

class NovaTabelaExemplo: UITableViewController {

    let reuseId = "celulaManeira"

    override func loadView() {
        super.loadView()

        self.tableView = UITableView(frame: .zero, style: .grouped)
        self.view = self.tableView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.tableView.register(UITableViewCell.self, forCellReuseIdentifier: reuseId)
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: reuseId, for: indexPath)

        cell.textLabel?.text = "Linha \(indexPath.row)"

        var bgConfig = cell.defaultBackgroundConfiguration()
        bgConfig.cornerRadius = 16
        bgConfig.backgroundInsets = .init(top: 4, leading: 4, bottom: 4, trailing: 4)
        bgConfig.shadowProperties.offset = .init(width: 8, height: 8)
        bgConfig.shadowProperties.color = .black
        bgConfig.shadowProperties.opacity = 0.05
        bgConfig.strokeColor = .systemGray
        bgConfig.strokeWidth = 1
        cell.backgroundConfiguration = bgConfig

        return cell
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5
    }
}


#Preview {
    NovaTabelaExemplo()
}
