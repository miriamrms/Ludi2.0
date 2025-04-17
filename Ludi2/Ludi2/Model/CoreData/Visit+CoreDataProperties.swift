//
//  Visit+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 16/04/25.
//
//

import Foundation
import CoreData


extension Visit {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Visit> {
        return NSFetchRequest<Visit>(entityName: "Visit")
    }

    @NSManaged public var date: Date?
    @NSManaged public var notification: String?
    @NSManaged public var rating: Double
    @NSManaged public var status: String?
    @NSManaged public var checklist: NSSet?
    @NSManaged public var user: User?

}

// MARK: Generated accessors for checklist
extension Visit {

    @objc(addChecklistObject:)
    @NSManaged public func addToChecklist(_ value: Item)

    @objc(removeChecklistObject:)
    @NSManaged public func removeFromChecklist(_ value: Item)

    @objc(addChecklist:)
    @NSManaged public func addToChecklist(_ values: NSSet)

    @objc(removeChecklist:)
    @NSManaged public func removeFromChecklist(_ values: NSSet)

}

extension Visit : Identifiable {

}
