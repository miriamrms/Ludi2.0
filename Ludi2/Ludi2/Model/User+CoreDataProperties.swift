//
//  User+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 14/04/25.
//
//

import Foundation
import CoreData


extension User {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<User> {
        return NSFetchRequest<User>(entityName: "User")
    }

    @NSManaged public var name: String?
    @NSManaged public var profileImage: String?
    @NSManaged public var signupSource: String?
    @NSManaged public var favoriteActivities: Park?
    @NSManaged public var scheduledVisits: Visit?

}

extension User : Identifiable {

}
