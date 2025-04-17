//
//  ProfileViewModel.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 14/04/25.
//

import Foundation
import UIKit

class ProfileViewModel {
    
    let coreDataManager = CoreDataManager.shared
    
    func getUserName() -> String{
        let user = coreDataManager.fetchUser().first
        if let userName = user?.name{
            return userName
        }
        return "Olá"
    }
    
    func updateUserName(name: String){
        if let user = coreDataManager.fetchUser().first{
            coreDataManager.updateUserName(user: user, name: name)
        }
    }
    
    func updateProfileImage(image: UIImage){
        if let user = coreDataManager.fetchUser().first{
            coreDataManager.updateUserImage(user: user, image: image)
        }
    }
    
    func getProfileImage() -> UIImage{
        let user = coreDataManager.fetchUser().first
        if let image = user?.image{
            return image
        }
        return UIImage(systemName: "photo.circle.fill")!
    }
    
}
