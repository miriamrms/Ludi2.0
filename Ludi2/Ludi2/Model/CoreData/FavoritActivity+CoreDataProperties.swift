//
//  FavoritActivity+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 16/04/25.
//
//

import Foundation
import CoreData


extension FavoritActivity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<FavoritActivity> {
        return NSFetchRequest<FavoritActivity>(entityName: "FavoritActivity")
    }

    @NSManaged public var image: String?
    @NSManaged public var name: String?
    @NSManaged public var outline: String?
    @NSManaged public var placeName: String?
    @NSManaged public var type: String?
    @NSManaged public var user: User?

}

extension FavoritActivity : Identifiable {

}
