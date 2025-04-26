//
//  FavotiteViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 25/04/25.
//

import Foundation

class FavoriteViewModel {
    
    private var favorites: [FavoriteActivity] = []
    
    init() {
        fetchFavorites()
    }
    
    // Busca atividades favoritas do Core Data
    func fetchFavorites() {
        let allFavorites = CoreDataManager.shared.fetchFavoriteActivities()
        self.favorites = allFavorites.sorted {
            ($0.name ?? "") < ($1.name ?? "")
        }
    }
    
    // Retorna a quantidade de atividades favoritas
    func numberOfFavorites() -> Int {
        return favorites.count
    }
    
    // Retorna uma atividade favorita formatada para exibição
    func formattedFavorite(at index: Int) -> (placeName: String, activityName: String)? {
        guard index < favorites.count else { return nil }
        let favorite = favorites[index]
        return (favorite.placeName ?? "Local desconhecido", favorite.name ?? "Atividade desconhecida")
    }


    
    // Retorna uma atividade favorita bruta (caso queira usar diretamente)
    func favorite(at index: Int) -> FavoriteActivity? {
        guard index < favorites.count else { return nil }
        return favorites[index]
    }
}
