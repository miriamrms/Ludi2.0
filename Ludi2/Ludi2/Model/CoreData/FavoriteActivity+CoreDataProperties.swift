//
//  FavoriteActivity+CoreDataProperties.swift
//  Ludi2
//
//  Created by Miriam Mendes on 25/04/25.
//
//

import Foundation
import CoreData


extension FavoriteActivity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<FavoriteActivity> {
        return NSFetchRequest<FavoriteActivity>(entityName: "FavoriteActivity")
    }

    @NSManaged public var image: String?
    @NSManaged public var name: String?
    @NSManaged public var outline: String?
    @NSManaged public var placeName: String?
    @NSManaged public var type: String?
    @NSManaged public var user: User?

}

extension FavoriteActivity : Identifiable {

}
