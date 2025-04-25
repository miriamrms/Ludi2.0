//
//  User+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 16/04/25.
//
//

import Foundation
import CoreData
import UIKit


extension User {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<User> {
        return NSFetchRequest<User>(entityName: "User")
    }

    @NSManaged public var image: UIImage?
    @NSManaged public var name: String?
    @NSManaged public var signupSource: String?
    @NSManaged public var activities: NSSet?
    @NSManaged public var visits: NSSet?

}

// MARK: Generated accessors for activities
extension User {

    @objc(addActivitiesObject:)
    @NSManaged public func addToActivities(_ value: FavoriteActivity)

    @objc(removeActivitiesObject:)
    @NSManaged public func removeFromActivities(_ value: FavoriteActivity)

    @objc(addActivities:)
    @NSManaged public func addToActivities(_ values: NSSet)

    @objc(removeActivities:)
    @NSManaged public func removeFromActivities(_ values: NSSet)

}

// MARK: Generated accessors for visits
extension User {

    @objc(addVisitsObject:)
    @NSManaged public func addToVisits(_ value: Visit)

    @objc(removeVisitsObject:)
    @NSManaged public func removeFromVisits(_ value: Visit)

    @objc(addVisits:)
    @NSManaged public func addToVisits(_ values: NSSet)

    @objc(removeVisits:)
    @NSManaged public func removeFromVisits(_ values: NSSet)

}

extension User : Identifiable {

}
