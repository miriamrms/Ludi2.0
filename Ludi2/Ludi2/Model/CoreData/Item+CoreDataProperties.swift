//
//  Item+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 16/04/25.
//
//

import Foundation
import CoreData


extension Item {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Item> {
        return NSFetchRequest<Item>(entityName: "Item")
    }

    @NSManaged public var check: Bool
    @NSManaged public var name: String?
    @NSManaged public var visit: Visit?
    
    public var unwrappedName: String{
        name ?? "Unknown Name"
    }

}

extension Item : Identifiable {

}
