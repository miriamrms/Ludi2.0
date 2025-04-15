//
//  CoreDataManager.swift
//  Ludi2
//
//  Created by Miriam Mendes on 14/04/25.
//

import Foundation
import CoreData


public class CoreDataManager {
    /// Shared instance
    static let shared = CoreDataManager()
    
    /// Persistence objects
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    /// Initializes Core Data container and context.
    init(){
        container = NSPersistentContainer(name: "Ludi")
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
    
    // MARK: CRUD
    
    /// Creates a new user and saves it to Core Data.
    func createUser(name: String, signupSource: String){
        let user = User(context: context)
        user.name = name
        user.signupSource = signupSource
        save()
    }
    
    
    
    
    
}
