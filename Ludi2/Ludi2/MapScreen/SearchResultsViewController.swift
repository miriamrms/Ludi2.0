//
//  SearchResultsViewController.swift
//  Ludi2
//
//  Created by Lívia Trindade on 08/05/25.
//
import UIKit

class SearchResultsViewController: UITableViewController {
  var filteredPlaces: [Place] = []
  // closure que será chamada quando o usuário tocar numa célula
  var didSelectPlace: ((Place) -> Void)?

  override func viewDidLoad() {
    super.viewDidLoad()
    tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
  }

  override func tableView(_ tableView: UITableView,
                          numberOfRowsInSection section: Int) -> Int {
    filteredPlaces.count
  }

  override func tableView(_ tableView: UITableView,
                          cellForRowAt indexPath: IndexPath
  ) -> UITableViewCell {
    let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
    cell.textLabel?.text = filteredPlaces[indexPath.row].name
    return cell
  }

  override func tableView(_ tableView: UITableView,
                          didSelectRowAt indexPath: IndexPath) {
    let place = filteredPlaces[indexPath.row]
    // chama a closure
    didSelectPlace?(place)
  }
}
