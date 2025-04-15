//
//  Activitie+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 14/04/25.
//
//

import Foundation
import CoreData


extension Activitie {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Activitie> {
        return NSFetchRequest<Activitie>(entityName: "Activitie")
    }

    @NSManaged public var image: String?
    @NSManaged public var latitude: Double
    @NSManaged public var longitude: Double
    @NSManaged public var name: String?
    @NSManaged public var type: String?

}

extension Activitie : Identifiable {

}
