//
//  UsernameViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
//

import Foundation

class UsernameViewModel {
    var model = UsernameModel(name: "", preferences: [], discoverySources: [])

    func updateName(_ name: String) {
        model.name = name
    }

    func togglePreference(_ preference: String) {
        if let index = model.preferences.firstIndex(of: preference) {
            model.preferences.remove(at: index)
        } else {
            model.preferences.append(preference)
        }
    }

    func toggleDiscoverySource(_ source: String) {
        if let index = model.discoverySources.firstIndex(of: source) {
            model.discoverySources.remove(at: index)
        } else {
            model.discoverySources.append(source)
        }
    }

    var canExplore: Bool {
        return !model.name.isEmpty
    }
}
