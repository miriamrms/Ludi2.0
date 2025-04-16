//
//  Visit+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 14/04/25.
//
//

import Foundation
import CoreData


extension Visit {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Visit> {
        return NSFetchRequest<Visit>(entityName: "Visit")
    }

    @NSManaged public var checklist: NSObject?
    @NSManaged public var date: Date?
    @NSManaged public var rating: Double
    @NSManaged public var status: String?

}

extension Visit : Identifiable {

}
