//
//  VisitScreenViewModel.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 14/04/25.
//

import UIKit

class VisitScreenViewModel{
    
    let coreDataManager = CoreDataManager.shared
    
    public var checklist: [ChecklistItem] = []
    
    public var notification: String = ""
    
    public var visits: [Visit] = []
    
    func createVisit(date: Date){
        coreDataManager.createVisit(date: date, notification: notification, checklist: checklist)
        getVisits()
    }
    
    func getVisits(){
        self.visits = coreDataManager.fetchVisit()
    }
    
    func deleteVisit(visit: Visit){
        coreDataManager.deleteVisit(visit: visit)
    }
    
}
