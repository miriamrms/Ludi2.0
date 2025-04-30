//
//  Weekday.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 29/04/25.
//
import Foundation

 enum Weekday: String, CaseIterable {
        case S, T, Q1, Q2, S2, S3, D

        var imageName: String {
            switch self {
            case .S: return "RushTime1"
            case .T: return "RushTime2"
            case .Q1: return "RushTime3"
            case .Q2: return "RushTime4"
            case .S2: return "RushTime5"
            case .S3: return "RushTime6"
            case .D: return "RushTime7"
            }
        }

        var displayText: String {
            switch self {
            case .Q1: return "Q"
            case .Q2: return "Q"
            case .S2: return "S"
            case .S3: return "S"
            default: return rawValue
            }
        }
    }

  
