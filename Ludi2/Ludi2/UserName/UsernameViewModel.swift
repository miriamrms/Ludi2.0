//
//  UsernameViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
//

//import Foundation
//
//class UsernameViewModel {
//    private(set) var model = UserModel()
//    
//    // I can only liberate the explore button if all the criteria is met. As such, the tags must be selected and the name written
//    var canExplore: Bool {
//        return !model.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
//               !model.preferences.isEmpty &&
//               !model.discoverySources.isEmpty
//    }
//
//    // Updating the name for the user's name
//    func updateName(_ name: String) {
//        model.name = name
//    }
//
//    // Alternating the preference tag color set up when its selected
//    func togglePreference(_ preference: String) {
//        if model.preferences.contains(preference) {
//            model.preferences.removeAll { $0 == preference }
//        } else {
//            model.preferences.append(preference)
//        }
//    }
//
//    // Alternating the discovery tag color set up when its selected
//    func toggleDiscoverySource(_ source: String) {
//        if model.discoverySources.contains(source) {
//            model.discoverySources.removeAll { $0 == source }
//        } else {
//            model.discoverySources.append(source)
//        }
//    }
//}

import Foundation

class UsernameViewModel {
    // The model that holds user data
    private(set) var model = UserModel()

    // Computed property that determines if the Explore button can be enabled
    var canExplore: Bool {
        return !model.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
               !model.preferences.isEmpty &&
               !model.discoverySources.isEmpty
    }

    // Updates the user's name
    func updateUserName(_ name: String) {
            model.name = name
        }

    // Toggle preference selection (adds or removes preference from the model)
    func togglePreference(_ preference: String) {
        if model.preferences.contains(preference) {
            model.preferences.removeAll { $0 == preference }
        } else {
            model.preferences.append(preference)
        }
    }

    // Toggle discovery source selection (adds or removes discovery source from the model)
    func toggleDiscoverySource(_ source: String) {
        if model.discoverySources.contains(source) {
            model.discoverySources.removeAll { $0 == source }
        } else {
            model.discoverySources.append(source)
        }
    }
}
