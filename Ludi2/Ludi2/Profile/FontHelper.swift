//
//  FontHelper.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 23/04/25.
//


import UIKit

struct FontHelper {
    
    static func roundedFont(
        textStyle: UIFont.TextStyle = .body,
        weight: UIFont.Weight = .regular,
        size: CGFloat? = nil
    ) -> UIFont {
        let baseDescriptor = UIFontDescriptor.preferredFontDescriptor(withTextStyle: textStyle)
        let roundedDescriptor = baseDescriptor.withDesign(.rounded) ?? baseDescriptor
        let traits: [UIFontDescriptor.TraitKey: Any] = [.weight: weight]
        let finalDescriptor = roundedDescriptor.addingAttributes([
            UIFontDescriptor.AttributeName.traits: traits
        ])
        return UIFont(descriptor: finalDescriptor, size: size ?? 0)
    }
}
