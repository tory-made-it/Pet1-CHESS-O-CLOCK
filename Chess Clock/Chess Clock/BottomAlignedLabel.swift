//
//  BottomAlignedLabel.swift
//  Chess Clock
//
//  Created by Владелец on 12.10.2025.
//
import UIKit

class BottomAlignedLabel: UILabel {
    override func drawText(in rect: CGRect) {
        let textRect = super.textRect(forBounds: rect, limitedToNumberOfLines: numberOfLines)
        let newRect = CGRect(
            x: textRect.minX,
            y: rect.maxY - textRect.height,
            width: textRect.width,
            height: textRect.height
        )
        super.drawText(in: newRect)
    }
}
