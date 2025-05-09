//
//  TipsDataService.swift
//  Ludi2
//
//  Created by Miriam Mendes on 17/04/25.
//

import Foundation

class TipsDataService{
    static let hygiene: [Tip] = [
        Tip(name: "Limpeza", image: "cleaning", imageAltText: "Álcool gel", needs: ["Lenços Umedecidos","Álcool em Gel", "Lenços de Papel"], description: """
Faça pausas regulares para higienizar as mãos da criança, após brincadeiras no playground ou exploração sensorial. 

Use lenços umedecidos para limpar o rosto e as mãos, e álcool gel antes de qualquer lanche ou refeição. 

Ensine a criança a cobrir o nariz e a boca ao espirrar e a limpar o rosto com lenços de papel.
"""),
        Tip(name: "Preparação", image: "notebook", imageAltText: "bloco de anotações amarelo", needs: ["Kit de Higiene", "Troca de roupa completa", "Protetor Solar", "Fraldas (se necessário)"], description: """
Prepare um kit de higiene fácil de carregar. Certifique-se de aplicar protetor solar e repelente de insetos na criança antes de sair de casa. 

Leve roupas extras para qualquer eventualidade, como suor excessivo, brincadeiras na areia, ou acidentes envolvendo necessidades fisiológicas. 

Coloque uma fralda adequada na criança para a ida ao parque, já que muitas enfrentam dificuldades específicas com a ida ao banheiro. 

Vale a pena verificar em nosso mapa a localização dos banheiros previamente.
"""),
        Tip(name: "Higiene Bucal", image: "brush", imageAltText: "Escova e pasta de dentes", needs: ["Escova de dente e pasta de dente", "Copo (para enxaguar boca)", "Lenços de papel ou toalha", "Garrafa de água"], description: """
Após o lanche ou piquenique, reserve um momento para cuidar da higiene bucal da criança. 

Use uma escova de dente portátil e pasta de dente para escovar os dentes.  Se possível, leve um copo para que a criança possa enxaguar a boca adequadamente. 

Use lenços de papel ou uma toalha pequena para limpar o rosto e a boca após escovar os dentes. 
"""),
        Tip(name: "Após Exercícios", image: "towel", imageAltText: "Toalha de banho azul", needs: ["Toalha Pequena", "Roupas e meias limpas", "Pente ou escova de cabelo"], description: """
Após atividades físicas intensas, como correr ou brincar no playground, a criança pode precisar de uma pausa para se refrescar. 

Use uma toalha pequena para secar o suor e ofereça uma troca de roupas limpas, incluindo meias, para maior conforto. 

Penteie o cabelo da criança para mantê-la confortável e arrumada. Esses cuidados ajudam a prevenir irritações na pele e mantêm a criança à vontade para continuar a visita.
""")
    ]
    
    static let food: [Tip] = [
        Tip(name: "Preparação", image: "notebook", imageAltText: "bloco de anotações amarelo", needs: ["Alimentos Selecionados", "Recipientes térmicos", "Talheres portáteis e guardanapos", "Garrafa de água reutilizável"], description: """
Antes de sair, repare um lanche que inclua os alimentos preferidos da criança, respeitando suas preferências alimentares restrições.

Leve talheres portáteis e guardanapos para facilitar a refeição, e encha uma garrafa de água reutilizável para garantir a hidratação ao longo do dia.

Use recipientes térmicos para transportar o lanche, preservando a qualidade e a frescura dos alimentos.
"""),
        Tip(name: "Lanches Hidratantes", image: "Fruits", imageAltText: "Frutas- banana, morango, maçã", needs: ["Frutas frescas de fácil manuseio", "Bebidas refrescantes", "Lenços umedecidos"], description: """
Durante a visita, planeje pequenas pausas para oferecer lanches saudáveis à criança.

Frutas frescas e snacks integrais são opções nutritivas e fáceis de consumir. 

Organize os lanches em porções individuais para facilitar o manuseio e evitar desperdício.

Ofereça bebidas refrescantes, como água de coco ou sucos naturais, para manter a hidratação. 

Após o lanche, use lenços umedecidos para limpar as mãos e o rosto da criança, garantindo conforto e higiene para continuar a brincadeira.
"""),
        Tip(name: "Piquenique", image: "basket", imageAltText: "Cesta de piquenique", needs: ["Alimentos práticos e do gosto da criança", "Manta ou toalhas", "Pratos e talheres descartáveis", "Garrafa de água ou suco"], description: """
Antes de sair, repare um lanche que inclua os alimentos preferidos da criança, respeitando suas preferências alimentares restrições.

Leve talheres portáteis e guardanapos para facilitar a refeição, e encha uma garrafa de água reutilizável para garantir a hidratação ao longo do dia.

Use recipientes térmicos para transportar o lanche, preservando a qualidade e a frescura dos alimentos.

Após chegar ao parque utilize sua manta/toalha para cobrir a grama nos espaços indicados para Piqueniques dispostos no mapa. E saboreie seu lanche!
"""),
        Tip(name: "Evitando Sobrecarga Sensorial", image: "headphone", imageAltText: "Abafador de ruídos infantil", needs: ["Fones de ouvidos ou protetores auriculares", "Local tranquilo e com pouca movimentação", "Alimentos familiares e previsíveis", "Manta ou almofada"], description: """
Para evitar sobrecarga sensorial durante as refeições, escolha um local do parque que seja calmo e longe de grandes multidões. 

Se a criança é sensível a ruídos, use fones de ouvido ou protetores auriculares.

Ofereça alimentos familiares e previsíveis, reduzindo o estresse que pode surgir com comidas novas ou texturas desconhecidas. 

Proporcione um ambiente confortável com uma manta ou almofada, permitindo que a criança se sinta à vontade enquanto come.
"""),
        Tip(name: "Visita às Barracas", image: "tent", imageAltText: "Barraca de feira – Com toldo listrado azul e frutas expostas.", needs: ["Investigar as opções de alimentos disponíveis nas barracas", "Lista de alimentos seguros e preferidos pela criança", "Talheres e pratos portáteis", "Álcool em gel"], description: """
Verifique as opções de alimentos disponíveis nas barracas ao redor do parque e identifique aquelas que oferecem comidas que a criança gosta ou pode consumir. 

Leve talheres e pratos portáteis, caso necessário, para facilitar a alimentação. 

Higienize as mãos da criança com álcool gel antes de comer. Essa preparação garante uma experiência alimentar segura e agradável, mesmo fora de casa.
""")
    ]
}
