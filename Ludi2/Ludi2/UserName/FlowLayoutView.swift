////
////  FlowLayoutView.swift
////  Ludi2
////
////  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
////
//

// This view will define the tags setup regarding one another (side by side until it hits the margins, then continues in the line bellow) as well as its internal setup (padding, frame and etcetetar)
import UIKit

class FlowLayoutView: UIView {

    // Spacing between items horizontally and vertically
    var horizontalSpacing: CGFloat = 8
    var verticalSpacing: CGFloat = 8

    // Positions subviews in a wrapping flow layout
    override func layoutSubviews() {
        super.layoutSubviews()

        var x: CGFloat = 0
        var y: CGFloat = 0
        var maxHeightInLine: CGFloat = 0 // Tallest item in the current line
        let maxWidth = bounds.width // Max width allowed for a line

        for view in subviews {
            let intrinsicSize = view.intrinsicContentSize
            let width = max(44, min(intrinsicSize.width, maxWidth)) // Enforce minimum and max width
            let height = max(44, intrinsicSize.height) // Enforce minimum height

            // Move to next line if current item doesn't fit
            if x + width > maxWidth {
                x = 0
                y += maxHeightInLine + verticalSpacing
                maxHeightInLine = 0
            }

            // Set frame for the current view
            view.frame = CGRect(x: x, y: y, width: width, height: height)

            // Update X position and max height for the line
            x += width + horizontalSpacing
            maxHeightInLine = max(maxHeightInLine, height)
        }
    }

    // Calculates the total intrinsic content size based on subviews
    override var intrinsicContentSize: CGSize {
        var totalHeight: CGFloat = 0
        var currentLineWidth: CGFloat = 0
        var currentLineHeight: CGFloat = 0
        let maxWidth = bounds.width > 0 ? bounds.width : UIScreen.main.bounds.width - 40

        for view in subviews {
            let intrinsicSize = view.intrinsicContentSize
            let width = max(44, min(intrinsicSize.width, maxWidth)) // Min and max width check
            let height = max(44, intrinsicSize.height) // Enforce minimum height

            // Wrap to next line if item won't fit
            if currentLineWidth + width > maxWidth {
                totalHeight += currentLineHeight + verticalSpacing
                currentLineWidth = 0
                currentLineHeight = 0
            }

            // Add width and update tallest height
            currentLineWidth += width + horizontalSpacing
            currentLineHeight = max(currentLineHeight, height)
        }

        // Add the last line height
        totalHeight += currentLineHeight
        return CGSize(width: maxWidth, height: totalHeight)
    }
}
