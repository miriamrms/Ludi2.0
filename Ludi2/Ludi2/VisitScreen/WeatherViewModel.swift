//
//  WeatherViewModel.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 14/04/25.
//


import WeatherKit
import CoreLocation

class WeatherViewModel: ObservableObject {
    @Published var temperature: String = "--°"
    private let weatherService = WeatherService()
    
    func fetchWeather(for location: CLLocation) async {
        do {
            let weather = try await weatherService.weather(for: location)
            let temp = weather.currentWeather.temperature.value
            let symbol = weather.currentWeather.temperature.unit.symbol
            DispatchQueue.main.async {
                self.temperature = "\(Int(temp))\(symbol)"
            }
        } catch {
            print("Erro ao buscar clima:", error)
        }
    }
}
