//
//  ProfileViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 14/04/25.
//

import Foundation
import UIKit

class ProfileViewModel {
    private(set) var model: UserModel
    
    // Static shared instance
    static var shared: ProfileViewModel?
    
    // Initialize the shared instance (if not already initialized)
    static func initializeShared(user: UserModel) {
        if shared == nil {
            shared = ProfileViewModel(user: user)
        }
    }

    init(user: UserModel) {
        self.model = user
    }

    var userName: String {
        return model.name
    }

    func updateUserName(_ name: String) {
        model.name = name
    }

    var profileImage: UIImage? {
        return model.profileImage
    }

    func updateProfileImage(_ image: UIImage) {
        model.profileImage = image
    }

    func getPreferences() -> [String] {
        return model.preferences
    }

    func getDiscoverySources() -> [String] {
        return model.discoverySources
    }

    func updatePreferences(_ preferences: [String]) {
        model.preferences = preferences
    }

    func updateDiscoverySources(_ sources: [String]) {
        model.discoverySources = sources
    }
}
