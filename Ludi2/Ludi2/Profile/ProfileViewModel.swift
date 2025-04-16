//
//  ProfileViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 14/04/25.
//

import Foundation
import UIKit

class ProfileViewModel {
    private(set) var model: UserModel
    
    var favorites: [(String, String)] = []
    
    // Static shared instance
    static var shared: ProfileViewModel?
    
    // Initialize the shared instance (if not already initialized)
    static func initializeShared(user: UserModel) {
        if shared == nil {
            shared = ProfileViewModel(user: user)
        }
    }
    
    init(user: UserModel) {
        self.model = user
    }
    
    var userName: String {
        return model.name
    }
    
    func updateUserName(_ name: String) {
        model.name = name
    }
    
    var profileImage: UIImage? {
        return model.profileImage
    }
    
    func updateProfileImage(_ image: UIImage) {
        model.profileImage = image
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
    
    
    //    func getDiscoverySources() -> [String] {
    //        return model.discoverySources
    //    }
    //
    //
    //    func updateDiscoverySources(_ sources: [String]) {
    //        model.discoverySources = sources
    //    }
}
