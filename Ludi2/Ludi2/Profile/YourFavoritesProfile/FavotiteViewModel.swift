//
//  FavotiteViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 25/04/25.
//

import Foundation

class FavoriteViewModel {
    
    private(set) var favorites: [FavoriteActivity] = []
    private(set) var selectedIndexes: Set<Int> = []
    var isEditingMode: Bool = false
    
    init() {
        fetchFavorites()
    }
    
    // Fetch my favorites from CoreData
    func fetchFavorites() {
        let allFavorites = CoreDataManager.shared.fetchFavoriteActivities()
        self.favorites = allFavorites.sorted {
            ($0.name ?? "") < ($1.name ?? "")
        }
    }
    
    // Return the amount of favorites
    func numberOfFavorites() -> Int {
        return favorites.count
    }
    
    // returns the favorite actitvity in the right format
    func formattedFavorite(at index: Int) -> (placeName: String, activityName: String)? {
        guard index < favorites.count else { return nil }
        let favorite = favorites[index]
        return (favorite.placeName ?? "Local desconhecido", favorite.name ?? "Atividade desconhecida")
    }
    
    // returns the favorite activity itself
    func favorite(at index: Int) -> FavoriteActivity? {
        guard index < favorites.count else { return nil }
        return favorites[index]
    }
    
    // verifies if the activity is selected in the table
    func isSelected(at index: Int) -> Bool {
        return selectedIndexes.contains(index)
    }
    
    // marks and unmarks thge activity selected by the indice
    func toggleSelection(at index: Int) {
        if selectedIndexes.contains(index) {
            selectedIndexes.remove(index)
        } else {
            selectedIndexes.insert(index)
        }
    }
    
    // deletes favorites activities
    func deleteSelectedFavorites() {
        // maked the array start from bigger to smaller to avoid errors
        let sortedIndexes = selectedIndexes.sorted(by: >)
        for index in sortedIndexes {
            let favorite = favorites[index]
            CoreDataManager.shared.deleteFavoriteActivity(activity: favorite)
            favorites.remove(at: index)
        }
        selectedIndexes.removeAll()
    }
    
    // clears the selection
    func clearSelection() {
        selectedIndexes.removeAll()
    }
}
