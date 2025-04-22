//
//  ActivitiesDataService.swift
//  Ludi2
//
//  Created by Miriam Mendes on 15/04/25.
//

import Foundation
import MapKit

class ActivitiesDataService{
 
    static let sensoryExploration = Activity(name: "Exploração Sensorial", description: "", image: "", types: [.sensorial,.fisico,.natureza])
    
    static let lightWalk = Activity(name: "Caminhada Leve", description: "", image: "", types: [.sensorial,.fisico,.natureza])
    
    static let playgroundVisit = Activity(name: "Visita ao Playground Inclusivo", description: "", image: "", types: [.fisico, .sensorial,.interacaoFisica])
    
    static let picnic = Activity(name: "Piquenique", description: "", image: "", types: [.alimentacao,.relaxamento,.interacaoFisica])
    
    static let bikeRide = Activity(name: "Passeio de Bicicleta ou Triciclo", description: "", image: "", types: [.fisico,.natureza,.seguranca])
    
    static let groundRelaxation = Activity(name: "Relaxamento no Jardim", description: "", image: "", types: [.relaxamento,.natureza,.sensorial])
    
    static let snackTents = Activity(name: "Lanche nas Barracas do Parque", description: "", image: "", types: [.alimentacao,.interacaoFisica])
    
    static let natureObservation = Activity(name: "Observarção da Natureza", description: "", image: "", types: [.natureza,.aprendizagem,.sensorial])
    
    static let creativeGames = Activity(name: "Brincadeiras Criativas", description: "", image: "", types: [.criatividade,.sensorial,.autonomia])
    
    static let physicalActivity = Activity(name: "Atividade Física no Playground Principal", description: "", image: "", types: [.fisico,.interacaoFisica,.seguranca])
    
    static let photoSession = Activity(name: "Sessão de Fotos Divertidas", description: "", image: "", types: [.interacaoFisica, .criatividade])
    
    
    static let places: [Place] = [
            
        Place(name: "Ciclofaixa", description: "Pista pavimentada, com uma alta frequência de pessoas no final de semana, praticando skate, bicicleta ou patins.", pinImage: "PinBike", placeImage: "CycleLane", activities: [bikeRide], coordinates: CLLocationCoordinate2D(latitude: -8.03694, longitude: -34.90352)),
            
            Place(name: "Casinha", description: "Espaço com sombra perto da pista de skate. Bom para descansar ou fazer atividades criativas – use quando não tiver aula acontecendo.", pinImage: "PinHome", placeImage: "LittleHouse", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03648, longitude: -34.90484)),
            
            Place(name: "Parque 1 - Adaptado", description: "Brinquedos adaptados para crianças com deficiência, próximos ao parque de metal.", pinImage: "PinBlue", placeImage: "ParkAdapted", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03672, longitude: -34.90582)),
            
            Place(name: "Parque 2 - Aventura", description: "Área com mais movimento, brinquedos para crianças maiores e estrutura de metal. Atenção: os brinquedos podem esquentar e o local é bem aberto.", pinImage: "PinOrange", placeImage: "ParkAdventure", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03643, longitude: -34.90537)),
            
            Place(name: "Parque 3 - Bebês", description: "Espaço para crianças pequenas, com brinquedos menores. Fica perto da pista de motocross e da igreja, podendo ser barulhento.", pinImage: "PinGreen", placeImage: "ParkBabies", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03789, longitude: -34.90470)),
            
            Place(name: "Parque 4 - Texturas", description: "Ideal para crianças pequenas, com brinquedos sensoriais. A área sul tem sombra para piqueniques, mas pode ser barulhenta.", pinImage: "PinYellow", placeImage: "ParkTextures", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03718, longitude: -34.90397)),
            
            Place(name: "Econúcleo", description: "Espaço calmo com sombra, jardim e mesas. Bom para lanches, relaxamento sensorial e atividades criativas em silêncio.", pinImage: "PinTree", placeImage: "Econucleo", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03575, longitude: -34.90476)),
            
            Place(name: "Gramado da Escultura", description: "Ótimo para piqueniques em área sombreada e tranquila. A grama e as folhas podem incomodar, e há sons de missa ao fundo.", pinImage: "PinFood", placeImage: "LawnOne", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03685, longitude: -34.90424)),
            
            Place(name: "Gramado da Casinha", description: "Gramado sombreado e calmo, ideal para piqueniques. Pode ficar agitado por causa da casinha, e a grama pode dificultar o acesso.", pinImage: "PinFood", placeImage: "LawnOne", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03634, longitude: -34.90469)),
            
            Place(name: "Bancos Coletivos", description: "Área tranquila com mesas e bancos, boa para criar. Mesmo com pessoas descansando, o ambiente é silencioso.", pinImage: "PinSeats", placeImage: "Seats", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03715, longitude: -34.90337)),
            
            Place(name: "Quiosques de Comida", description: "Quiosques com opções naturais: frutas, água de coco, tapioca e sucos.", pinImage: "PinTent", placeImage: "Tent", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03657, longitude: -34.90356)),
            
            Place(name: "Pista de Caminhada", description: "Pista pavimentada, usada para esportes leves. Fica mais movimentada nos finais de semana.", pinImage: "PinRun", placeImage: "Walk", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03668, longitude: -34.90379))
        ]
        
    }

