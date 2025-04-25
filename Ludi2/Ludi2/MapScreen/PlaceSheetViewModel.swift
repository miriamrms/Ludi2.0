//
//  PlaceSheetViewModel.swift
//  Ludi2
//
//  Created by Miriam Mendes on 25/04/25.
//

import UIKit
import CoreData

class PlaceSheetViewModel {
    
    let coreDataManager = CoreDataManager.shared
    
    
    func saveActivity(activity: Activity, placeName: String) {
        coreDataManager.createFavoriteActivities(activity: activity, placeName: placeName)
    }
    
    func deleteActivity(activity: Activity, placeName: String){
        let activities = coreDataManager.fetchFavoriteActivities()
        for act in activities{
            if act.name == activity.name && act.placeName == placeName{
                coreDataManager.deleteFavoriteActivity(activity: act)
            }
        }
    }
    
    
}
