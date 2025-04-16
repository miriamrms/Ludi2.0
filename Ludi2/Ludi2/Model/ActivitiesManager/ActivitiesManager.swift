//
//  ActivitiesManager.swift
//  Ludi2
//
//  Created by Miriam Mendes on 15/04/25.
//

import Foundation
import MapKit

class ActivitiesManager:  ObservableObject{
    
    
    @Published var places: [Place] = ActivitiesDataService.places
    
    static var shared = ActivitiesManager()
    
}


