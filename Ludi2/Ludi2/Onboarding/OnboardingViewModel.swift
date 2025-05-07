//
//  OnboardingViewModel.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 07/04/25.
//

import UIKit

class OnboardingViewModel {
    private let page: OnboardingPage

    let currentPage: Int
    let totalPages: Int
    let imageAltText: String

    init(page: OnboardingPage, currentPage: Int, totalPages: Int) {
        self.page = page
        self.currentPage = currentPage
        self.totalPages = totalPages
        self.imageAltText = page.imageAltText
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

