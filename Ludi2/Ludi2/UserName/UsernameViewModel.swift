//
//  UsernameViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
//

import Foundation

class UsernameViewModel {
    
    let defaults = UserDefaults.standard
    
    let coreDataManager = CoreDataManager.shared
    // The model that holds user data
    private(set) var model = UserModel()
    
    // Computed property that determines if the Explore button can be enabled
    var canExplore: Bool {
        return !model.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !model.discoverySources.isEmpty
    }
    
    // Updates the user's name
    func updateUserName(_ name: String) {
        model.name = name
    }
    
    func createUser() {
        coreDataManager.createUser(name: model.name, signupSource: model.discoverySources)
        UserDefaults.standard.set(true, forKey: "onboardingDidFinished")
    }
    
    // Toggle discovery source selection (adds or removes discovery source from the model)
    // Seleciona apenas uma discovery source por vez
    func updateDiscoverySource(_ source: String) {
        model.discoverySources = source
    }
    
}
