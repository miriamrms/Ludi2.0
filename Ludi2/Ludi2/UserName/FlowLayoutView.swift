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

    // espaco horizontal e vertical
    var horizontalSpacing: CGFloat = 8
    var verticalSpacing: CGFloat = 8

    // Posicao das tags
    override func layoutSubviews() {
        super.layoutSubviews()

        var x: CGFloat = 0
        var y: CGFloat = 0
        var maxHeightInLine: CGFloat = 0
        let maxWidth = bounds.width // comprimento max da linha pra tag nao sair da tla

        for view in subviews {
            let intrinsicSize = view.intrinsicContentSize
            let width = max(44, min(intrinsicSize.width, maxWidth))
            let height = max(44, intrinsicSize.height)

            // desce a linha se n couber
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

    // calcula o tamanho total das tags (subviews)
    override var intrinsicContentSize: CGSize {
        var totalHeight: CGFloat = 0
        var currentLineWidth: CGFloat = 0
        var currentLineHeight: CGFloat = 0
        let maxWidth = bounds.width > 0 ? bounds.width : UIScreen.main.bounds.width - 40

        for view in subviews {
            let intrinsicSize = view.intrinsicContentSize
            let width = max(44, min(intrinsicSize.width, maxWidth)) // largura max e min da tag
            let height = max(44, intrinsicSize.height) // altura minima da tag

            // altura da linha
            if currentLineWidth + width > maxWidth {
                totalHeight += currentLineHeight + verticalSpacing
                currentLineWidth = 0
                currentLineHeight = 0
            }

            // atualiza o tamanho da tag de acoro com a necessidade
            currentLineWidth += width + horizontalSpacing
            currentLineHeight = max(currentLineHeight, height)
        }

        // altura da ultima linha
        totalHeight += currentLineHeight
        return CGSize(width: maxWidth, height: totalHeight)
    }
}
