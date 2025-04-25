//
//  VisitViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 24/04/25.
//

//import Foundation
//
//class VisitViewModel {
//    
//    private var visits: [Visit] = []
//    
//    init() {
//        fetchVisits()
//    }
//    
//    /// Busca visitas do Core Data
//    func fetchVisits() {
//        let allVisits = CoreDataManager.shared.fetchVisit()
//        let now = Date()
//
//        self.visits = allVisits
//            .filter { $0.date != nil && $0.date! >= now } // só visitas futuras (ou do dia)
//            .sorted { $0.date! < $1.date! } // mais próximas primeiro
//    }
//
//    
//    /// Retorna a quantidade de visitas
//    func numberOfVisits() -> Int {
//        return visits.count
//    }
//
//    /// Retorna uma visita formatada para exibição
//    func formattedVisit(at index: Int) -> (day: String, date: String, month: String)? {
//        guard index < visits.count, let visitDate = visits[index].date else {
//            return nil
//        }
//        return Self.formatDateComponents(from: visitDate)
//    }
//
//    /// Retorna uma visita bruta (caso queira usar diretamente)
//    func visit(at index: Int) -> Visit? {
//        guard index < visits.count else { return nil }
//        return visits[index]
//    }
//
//    /// Formata uma data para (Dia da semana, Dia, Mês)
//    private static func formatDateComponents(from date: Date) -> (String, String, String) {
//        let formatter = DateFormatter()
//        formatter.locale = Locale(identifier: "pt_BR")
//        
//        formatter.dateFormat = "EEEE"
//        let day = formatter.string(from: date).capitalized
//        
//        formatter.dateFormat = "dd"
//        let dateString = formatter.string(from: date)
//        
//        formatter.dateFormat = "MMMM"
//        let month = formatter.string(from: date).capitalized
//        
//        return (day, dateString, month)
//    }
//}

import Foundation

class VisitViewModel {
    
    private var visits: [Visit] = []
    
    init() {
        fetchVisits()
    }
    
    /// Busca visitas do Core Data
    func fetchVisits() {
        let allVisits = CoreDataManager.shared.fetchVisit()
        let now = Date()

        self.visits = allVisits
            .filter { $0.date != nil && $0.date! >= now } // só visitas futuras (ou do dia)
            .sorted { $0.date! < $1.date! } // mais próximas primeiro
    }
    
    /// Retorna a quantidade de visitas
    func numberOfVisits() -> Int {
        return visits.count
    }

    /// Retorna uma visita formatada por extenso (para telas como YourVisitsViewController)
    func formattedVisitFull(at index: Int) -> (day: String, date: String, month: String)? {
        guard index < visits.count, let visitDate = visits[index].date else { return nil }
        return Self.formatDateComponents(from: visitDate, abbreviated: false)
    }

    /// Retorna uma visita formatada de forma abreviada (para cards e resumos)
    func formattedVisitAbbreviated(at index: Int) -> (day: String, date: String, month: String)? {
        guard index < visits.count, let visitDate = visits[index].date else { return nil }
        return Self.formatDateComponents(from: visitDate, abbreviated: true)
    }

    /// Retorna uma visita bruta (caso queira usar diretamente)
    func visit(at index: Int) -> Visit? {
        guard index < visits.count else { return nil }
        return visits[index]
    }

    /// Formata uma data para (Dia da semana, Dia, Mês)
    private static func formatDateComponents(from date: Date, abbreviated: Bool) -> (String, String, String) {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "pt_BR")

        formatter.dateFormat = abbreviated ? "EE" : "EEEE"
        let day = formatter.string(from: date).capitalized

        formatter.dateFormat = "dd"
        let dateString = formatter.string(from: date)

        formatter.dateFormat = abbreviated ? "MMM" : "MMMM"
        let month = formatter.string(from: date).capitalized

        return (day, dateString, month)
    }
}
