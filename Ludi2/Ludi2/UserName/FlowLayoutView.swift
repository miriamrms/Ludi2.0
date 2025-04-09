//
//  FlowLayoutView.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
//

import UIKit

class FlowLayoutView: UIView {

    var horizontalSpacing: CGFloat = 8
    var verticalSpacing: CGFloat = 8

    override func layoutSubviews() {
        super.layoutSubviews()
        var x: CGFloat = 0
        var y: CGFloat = 0
        var maxHeightInLine: CGFloat = 0

        subviews.forEach { view in
            let size = view.intrinsicContentSize
            let width = min(size.width, bounds.width) // evita estourar borda
            let height = size.height

            if x + width > bounds.width {
                x = 0
                y += maxHeightInLine + verticalSpacing
                maxHeightInLine = 0
            }

            view.frame = CGRect(x: x, y: y, width: width, height: height)
            x += width + horizontalSpacing
            maxHeightInLine = max(maxHeightInLine, height)
        }
    }

    override var intrinsicContentSize: CGSize {
        layoutIfNeeded()

        var totalHeight: CGFloat = 0
        var currentLineWidth: CGFloat = 0
        var currentLineHeight: CGFloat = 0

        subviews.forEach { view in
            let size = view.intrinsicContentSize
            if currentLineWidth + size.width > bounds.width {
                totalHeight += currentLineHeight + verticalSpacing
                currentLineWidth = 0
                currentLineHeight = 0
            }

            currentLineWidth += size.width + horizontalSpacing
            currentLineHeight = max(currentLineHeight, size.height)
        }

        totalHeight += currentLineHeight
        return CGSize(width: bounds.width, height: totalHeight)
    }
}
