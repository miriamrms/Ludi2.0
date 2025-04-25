//
//  ActivitiesDataService.swift
//  Ludi2
//
//  Created by Miriam Mendes on 15/04/25.
//

import Foundation
import MapKit

class ActivitiesDataService{
    
    static let sensoryExploration = Activity(name: "Exploração Sensorial", description: """
                                             Explore o Econúcleo, caminhe por todos os ambientes que sua criança tenha interesse.

                                             **Explore diferentes texturas** do chão, como grama, areia e terra, permitindo que a criança tenha uma experiência sensorial rica.
                                             """, image: "Explore", types: [.sensorial,.fisico,.natureza])
    
    static let lightWalk = Activity(name: "Caminhada Leve", description: """
                                             Faça uma caminhada tranquila pelas trilhas pavimentadas. 
                                             
                                             **Explore diferentes texturas do chão,** como grama, areia e terra, permitindo que a criança tenha uma experiência sensorial rica.
                                             """, image: "Walking", types: [.sensorial,.fisico,.natureza])
    
    static let playgroundVisit = Activity(name: "Visita ao Playground Inclusivo", description: """
Vá ao playground acessível, onde a criança pode brincar em equipamentos seguros e adaptados. 

**Passe o tempo necessário, deixando a criança explorar no seu próprio ritmo.**
""", image: "Inclusion", types: [.fisico, .sensorial,.interacaoFisica])
    
    static let picnic = Activity(name: "Piquenique", description: """
                                 Faça um piquenique em uma das áreas reservadas. 
                                 
                                 Traga os lanches favoritos da criança e aproveite o tempo juntos em um ambiente calmo e relaxante. **Buscar opções leves e saudáveis.**
                                 """, image: "Picnic", types: [.alimentacao,.relaxamento,.interacaoFisica])
    
    static let bikeRide = Activity(name: "Passeio de Bicicleta ou Triciclo", description: """
**Leve a criança para um passeio pela ciclovia** do parque. 

Esteja atento ao ritmo dela e faça paradas para descanso, se necessário. 

Aproveite a oportunidade para **ensinar regras básicas de segurança no trânsito.**
""", image: "Bike", types: [.fisico,.natureza,.seguranca])
    
    static let groundRelaxation = Activity(name: "Relaxamento no Jardim", description: """
**Encontre um lugar tranquilo no parque,** de preferência à sombra, e deixe a criança relaxar. 

Leia um livro junto ou deixe-a brincar com seus brinquedos preferidos em um ambiente calmo.
""", image: "Relax", types: [.relaxamento,.natureza,.sensorial])
    
    static let snackTents = Activity(name: "Lanche nos Quiosques", description: """
Após explorar o parque, **faça uma pausa para o lanche em um dos quiosques nas bordas do parque** com opções que agradem ou se adaptem à criança. 

**Use esse momento para conversar sobre a experiência** e, se possível, escolha um local tranquilo e confortável para comer.
""", image: "Tent", types: [.alimentacao,.interacaoFisica])
    
    static let natureObservation = Activity(name: "Observação da Natureza", description: """

""", image: "Nature", types: [.natureza,.aprendizagem,.sensorial])
    
    static let creativeGames = Activity(name: "Brincadeiras Criativas", description: """
Escolha um local tranquilo e incentive a criança a se expressar por meio de atividades criativas. 

Se preferir, leve massinha ou **brinquedos que estimulem a imaginação e a coordenação motora.**
""", image: "Creativity", types: [.criatividade,.sensorial,.autonomia])
    
    static let physicalActivity = Activity(name: "Atividade Física no Playground", description: """
Leve a criança ao playground principal para brincar nos escorregadores altos e pontes suspensas. 

**Deixe-a explorar os brinquedos em seu próprio ritmo,** sempre acompanhada por um adulto para garantir a segurança.
""", image: "PhysicalActivity", types: [.fisico,.interacaoFisica,.seguranca])
    
    static let photoSession = Activity(name: "Sessão de Fotos Divertidas", description: """
Explore o parque com a criança e tire fotos divertidas em diferentes locais, como perto das árvores, no playground ou junto a esculturas e pontos de interesse. 

**Deixe a criança escolher onde quer tirar as fotos e incentive-a a fazer poses criativas.** Ao final, você pode rever as fotos juntos, criando boas lembranças do dia.
""", image: "Pictures", types: [.interacaoFisica, .criatividade])
    
    
    static let places: [Place] = [
        
        Place(name: "Ciclofaixa", description: "Pista pavimentada, com uma alta frequência de pessoas no final de semana, praticando skate, bicicleta ou patins.", pinImage: "PinBike", placeImage: "CycleLane", activities: [bikeRide], coordinates: CLLocationCoordinate2D(latitude: -8.03694, longitude: -34.90352)),
        
        Place(name: "Casinha", description: "Espaço com sombra perto da pista de skate. Bom para descansar ou fazer atividades criativas – use quando não tiver aula acontecendo.", pinImage: "PinHome", placeImage: "LittleHouse", activities: [photoSession], coordinates: CLLocationCoordinate2D(latitude: -8.03648, longitude: -34.90484)),
        
        Place(name: "Parque 1 - Adaptado", description: "Brinquedos adaptados para crianças com deficiência, próximos ao parque de metal.", pinImage: "PinBlue", placeImage: "ParkAdapted", activities: [playgroundVisit, photoSession], coordinates: CLLocationCoordinate2D(latitude: -8.03672, longitude: -34.90582)),
        
        Place(name: "Parque 2 - Aventura", description: "Área com mais movimento, brinquedos para crianças maiores e estrutura de metal. Atenção: os brinquedos podem esquentar e o local é bem aberto.", pinImage: "PinOrange", placeImage: "ParkAdventure", activities: [physicalActivity,photoSession], coordinates: CLLocationCoordinate2D(latitude: -8.03643, longitude: -34.90537)),
        
        Place(name: "Parque 3 - Bebês", description: "Espaço para crianças pequenas, com brinquedos menores. Fica perto da pista de motocross e da igreja, podendo ser barulhento.", pinImage: "PinGreen", placeImage: "ParkBabies", activities: [physicalActivity, photoSession], coordinates: CLLocationCoordinate2D(latitude: -8.03789, longitude: -34.90470)),
        
        Place(name: "Parque 4 - Texturas", description: "Ideal para crianças pequenas, com brinquedos sensoriais. A área sul tem sombra para piqueniques, mas pode ser barulhenta.", pinImage: "PinYellow", placeImage: "ParkTextures", activities: [physicalActivity, photoSession], coordinates: CLLocationCoordinate2D(latitude: -8.03718, longitude: -34.90397)),
        
        Place(name: "Econúcleo", description: "Espaço calmo com sombra, jardim e mesas. Bom para lanches, relaxamento sensorial e atividades criativas em silêncio.", pinImage: "PinTree", placeImage: "Econucleo", activities: [sensoryExploration, creativeGames], coordinates: CLLocationCoordinate2D(latitude: -8.03575, longitude: -34.90476)),
        
        Place(name: "Gramado da Escultura", description: "Ótimo para piqueniques em área sombreada e tranquila. A grama e as folhas podem incomodar, e há sons de missa ao fundo.", pinImage: "PinFood", placeImage: "LawnOne", activities: [lightWalk, picnic, groundRelaxation], coordinates: CLLocationCoordinate2D(latitude: -8.03685, longitude: -34.90424)),
        
        Place(name: "Gramado da Casinha", description: "Gramado sombreado e calmo, ideal para piqueniques. Pode ficar agitado por causa da casinha, e a grama pode dificultar o acesso.", pinImage: "PinFood", placeImage: "LawnOne", activities: [lightWalk, picnic, groundRelaxation], coordinates: CLLocationCoordinate2D(latitude: -8.03634, longitude: -34.90469)),
        
        Place(name: "Bancos Coletivos", description: "Área tranquila com mesas e bancos, boa para criar. Mesmo com pessoas descansando, o ambiente é silencioso.", pinImage: "PinSeats", placeImage: "Seats", activities: [creativeGames], coordinates: CLLocationCoordinate2D(latitude: -8.03715, longitude: -34.90337)),
        
        Place(name: "Quiosques de Comida", description: "Quiosques com opções naturais: frutas, água de coco, tapioca e sucos.", pinImage: "PinTent", placeImage: "Tent", activities: [snackTents], coordinates: CLLocationCoordinate2D(latitude: -8.03657, longitude: -34.90356)),
        
        Place(name: "Pista de Caminhada", description: "Pista pavimentada, usada para esportes leves. Fica mais movimentada nos finais de semana.", pinImage: "PinRun", placeImage: "Walk", activities: [lightWalk], coordinates: CLLocationCoordinate2D(latitude: -8.03668, longitude: -34.90379)),
        
        Place(name: "Banheiro", description: "Instalações sanitárias disponíveis para uso no parque.", pinImage: "PinRestroom", placeImage: "Restroom", activities: [], coordinates: CLLocationCoordinate2D(latitude: -8.03761, longitude: -34.90341))
    ]
    
}

