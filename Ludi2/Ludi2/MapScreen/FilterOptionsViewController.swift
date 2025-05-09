//
//  FilterOptionsViewController.swift
//  Ludi2
//
//  Created by Miriam Mendes on 08/05/25.
//

import Foundation
import UIKit

class FilterOptionsViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    weak var parentViewModel: ExploreViewModel?
    
    private var text: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.text = "Filtre por preferencias que farão sua visita e da sua criança melhor"
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = .rounded(ofSize: 15, weight: .medium)
        return variable
    }()
    
    var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.backgroundColor = .clear
        cv.register(TypeCell.self, forCellWithReuseIdentifier: TypeCell.identifier)
        return cv
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .green2
        setupViews()
    }
    
    private func setupViews(){
        view.addSubview(text)
        view.addSubview(collectionView)
        collectionView.dataSource = self
        collectionView.delegate = self
        setConstrains()
        setupNavigationBar()
    }
    private func setConstrains(){
        NSLayoutConstraint.activate([
            text.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 70),
            text.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            text.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 16),
            collectionView.topAnchor.constraint(equalTo: text.bottomAnchor, constant: 40),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            
        ])
    }
    private func setupNavigationBar() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.titleTextAttributes = [
          .foregroundColor: UIColor(named: "Black") ?? .black
        ]
        navigationItem.title = "Mais Preferências"
        navigationController?.navigationBar.tintColor = UIColor(named: "Black")
        navigationItem.titleView?.accessibilityLabel = "Título da tela: Perfil"
        navigationItem.rightBarButtonItem?.accessibilityLabel = ""
      }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if let viewModel = parentViewModel{
            return viewModel.allFilterTypes.count
        }
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TypeCell.identifier , for: indexPath) as? TypeCell  else{
            fatalError("The table View could not dequeue a Custom CELL.")
        }
        
        if let viewModel = parentViewModel{
            let textLabel = viewModel.allFilterTypes[indexPath.item].rawValue
            if viewModel.filterTypes.contains(viewModel.allFilterTypes[indexPath.item]){
                cell.configure(with: textLabel, and: "Orange2")
            }
            else{
                cell.configure(with: textLabel, and: "Orange1")
            }
            
            cell.accessibilityLabel = "Botão de \(textLabel)"
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if let viewModel = parentViewModel{
            let text = viewModel.allFilterTypes[indexPath.item].rawValue
            let label = UILabel()
            label.font = .rounded(ofSize: 17, weight: .medium)
            label.text = text
            label.sizeToFit()
            
            let padding: CGFloat = 32 // 16 left + 16 right, ajuste se quiser
            let width = label.frame.width + padding
            
            return CGSize(width: width, height: 44)
        }
        
        return CGSize(width: 100, height: 44)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if let viewModel = parentViewModel{
            
            let typeSelected = viewModel.allFilterTypes[indexPath.item]
            if viewModel.filterTypes.contains(typeSelected){
                if let index = viewModel.filterTypes.firstIndex(of: typeSelected){
                    viewModel.filterTypes.remove(at: index)
                }
            }
            else{
                viewModel.filterTypes.append(viewModel.allFilterTypes[indexPath.item])
            }
            
        }
        collectionView.reloadData()
    }
    
}

#Preview {
    FilterOptionsViewController()
}


//let checklistVC = ChecklistViewController()
//checklistVC.parentViewModel = self.visitViewModel
//addChild(checklistVC)
//view.addSubview(checklistVC.view)
//checklistVC.view.translatesAutoresizingMaskIntoConstraints = false
//checklistVC.didMove(toParent: self)


//private func openDetailedTip(for tip: Tip, and type: TipType?) {
//    if let tipType = type{
//        let vc = DetailedTipViewController(type: tipType, tip: tip)
//        navigationItem.backButtonDisplayMode = .minimal
//        navigationController?.pushViewController(vc, animated: true)
//    }
//}
//
//private func setupNavigationBar() {
//    
//    let appearance = UINavigationBarAppearance()
//    appearance.configureWithOpaqueBackground()
//    appearance.titleTextAttributes = [
//      .foregroundColor: UIColor(named: "Black") ?? .black
//    ]
//    navigationItem.title = type.rawValue
//    navigationController?.navigationBar.tintColor = UIColor(named: "Black")
//    navigationItem.titleView?.accessibilityLabel = "Título da tela: Perfil"
//    navigationItem.rightBarButtonItem?.accessibilityLabel = ""
//  }
