//
//  CoreDataManager.swift
//  Ludi2
//
//  Created by Miriam Mendes on 14/04/25.
//

import Foundation
import CoreData
import UIKit


public class CoreDataManager {
    /// Shared instance
    static let shared = CoreDataManager()
    
    /// Persistence objects
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    /// Initializes Core Data container and context.
    init(){
        container = NSPersistentContainer(name: "LudiModel")
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Error loading core data \(error.localizedDescription)")
            }
        }
        context = container.viewContext
        print("working")
    }
    
    /// Saves into Core Data .
    func save(){
        do {
            try context.save()
        } catch(let error){
            print("Error saving core data \(error.localizedDescription)")
        }
    }
    
    // MARK: User CRUD
    
    /// Creates a new user and saves it to Core Data.
    func createUser(name: String, signupSource: String){
        let user = User(context: context)
        user.name = name
        user.signupSource = signupSource
        save()
    }
    
    func fetchUser() -> [User] {
        let request: NSFetchRequest<User> = User.fetchRequest()
        do {
            return try context.fetch(request)
        } catch {
            print("error fetching \(error)")
            return []
        }
    }
    
    func updateUserName(user: User, name: String){
        user.name = name
        save()
    }
    
    func updateUserImage(user: User, image: UIImage){
        user.image = image
        save()
    }
    
    // MARK: Activities CRUD
    
    func createFavoriteActivities(activity: Activity, placeName: String){
        let favActivity = FavoriteActivity(context: context)
        favActivity.name = activity.name
        favActivity.image = activity.image
        favActivity.outline = activity.description
        favActivity.placeName = placeName
        save()
    }
    
    func fetchFavoriteActivities()->[FavoriteActivity]{
        let request: NSFetchRequest<FavoriteActivity> = FavoriteActivity.fetchRequest()
        do {
            return try context.fetch(request)
        } catch {
            print("error fetching \(error)")
            return []
        }
    }
    
    func deleteFavoriteActivity(activity: FavoriteActivity){
        context.delete(activity)
        save()
    }
    
    
    // MARK: Visits CRUD
    
    func createVisit(date: Date, notification: String, checklist: [ChecklistItem]){
        let visit = Visit(context: context)
        visit.date = date
        visit.notification = notification
        visit.status = "To Go"
        
        for item in checklist{
            let itemToSave = Item(context: context)
            itemToSave.name = item.text
            itemToSave.check = item.isChecked
            visit.addToChecklist(itemToSave)
        }
        
        do {
            try context.save()
        }
        catch {
            print("Failed Saving!")
        }
    }
    
    func fetchVisit() -> [Visit] {
        let request: NSFetchRequest<Visit> = Visit.fetchRequest()
        do {
            return try context.fetch(request)
        } catch {
            print("error fetching \(error)")
            return []
        }
    }
    
    //    func getVisitChecklist(visit: Visit) -> [Item]{
    //        if let checklist = visit.checklist as? Set<Item> {
    //            return Array(checklist)
    //        }
    //        return []
    //    }
    
    func getVisitChecklist(visit: Visit) -> [Item] {
        
        let checklist = visit.checklist as? Set<Item> ?? []
        
        return checklist.sorted {
            $0.unwrappedName < $1.unwrappedName
        }
    }
    
    func deleteVisit(visit: Visit){
        context.delete(visit)
        save()
    }
    
}
