//
//  Park+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 14/04/25.
//
//

import Foundation
import CoreData


extension Park {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Park> {
        return NSFetchRequest<Park>(entityName: "Park")
    }

    @NSManaged public var latitude: Double
    @NSManaged public var longitude: Double
    @NSManaged public var name: String?
    @NSManaged public var activities: Activitie?

}

extension Park : Identifiable {

}
