//
//  ProfileViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 14/04/25.
//

import Foundation
import UIKit

class ProfileViewModel {
    
    let coreDataManager = CoreDataManager.shared

    var favorites: [(String, String)] = []
    
    func getUserName() -> String{
        let user = coreDataManager.fetchUser().first
        if let userName = user?.name{
            return userName
        }
        return "Olá"
    }
    
    func updateUserName(name: String){
        if let user = coreDataManager.fetchUser().first{
            coreDataManager.updateUserName(user: user, name: name)
        }
    }
    
    func updateProfileImage(image: UIImage){
        if let user = coreDataManager.fetchUser().first{
            coreDataManager.updateUserImage(user: user, image: image)
        }
    }
    
    func getProfileImage() -> UIImage{
        let user = coreDataManager.fetchUser().first
        if let image = user?.image{
            return image
        }
        return UIImage(systemName: "photo.circle.fill")!
    }
    
    private func loadFavorites() {
             // Aqui você pode buscar os dados de um banco local, arquivo ou qualquer fonte
             // Vamos simular por enquanto:
             favorites = [
                 ("Passeio de Bicicleta ou Triciclo", "Uma atividade divertida e saudável ao ar livre."),
                 ("Atividade Física no Playground", "Movimente-se com segurança e diversão."),
                 ("Sessão de Fotos Divertidas", "Tire fotos criativas e registre o momento."),
                 ("Caminhada", "Desfrute de uma caminhada tranquila com os amigos.")
             ]
         }

}
