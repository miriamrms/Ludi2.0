//
//  OnboardingViewModel.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 07/04/25.
//

import UIKit

class OnboardingViewModel {
    let page: OnboardingPage

    init(page: OnboardingPage) {
        self.page = page
    }

    var titleLines: [String] {
        return page.title.components(separatedBy: "\n")
    }

    var image: UIImage? {
        return UIImage(named: page.imageName)
    }

    var message: String {
        return page.message
    }

    var nextPageIdentifier: String {
        return page.nextPageIdentifier
    }
}
