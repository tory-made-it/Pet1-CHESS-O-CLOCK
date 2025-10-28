import UIKit


//  SetColor.swift
//  Chess Clock
//
//  Created by Владелец on 03.10.2025.
//

extension SettingsView {
    @objc func setRed() {
            time1.backgroundColor = MainColor.red.myColor
            time3.backgroundColor = MainColor.red.myColor
            time5.backgroundColor = MainColor.red.myColor
            time10.backgroundColor = MainColor.red.myColor
            custom.backgroundColor = MainColor.red.myColor
            background.backgroundColor = SubColor.red.myColor
        currentSubColor = SubColor.red.myColor
        currentMainColor = MainColor.red.myColor
    }
    
    @objc func setGreen() {
            time1.backgroundColor = MainColor.green.myColor
            time3.backgroundColor = MainColor.green.myColor
            time5.backgroundColor = MainColor.green.myColor
            time10.backgroundColor = MainColor.green.myColor
            custom.backgroundColor = MainColor.green.myColor
            background.backgroundColor = SubColor.green.myColor
        currentSubColor = SubColor.green.myColor
        currentMainColor = MainColor.green.myColor
        }
    
    @objc func setBlue() {
            time1.backgroundColor = MainColor.blue.myColor
            time3.backgroundColor = MainColor.blue.myColor
            time5.backgroundColor = MainColor.blue.myColor
            time10.backgroundColor = MainColor.blue.myColor
            custom.backgroundColor = MainColor.blue.myColor
            background.backgroundColor = SubColor.blue.myColor
        currentSubColor = SubColor.blue.myColor
        currentMainColor = MainColor.blue.myColor
        }
    
    @objc func setBlack() {
            time1.backgroundColor = MainColor.black.myColor
            time3.backgroundColor = MainColor.black.myColor
            time5.backgroundColor = MainColor.black.myColor
            time10.backgroundColor = MainColor.black.myColor
            custom.backgroundColor = MainColor.black.myColor
            background.backgroundColor = SubColor.black.myColor
        currentSubColor = SubColor.black.myColor
        currentMainColor = MainColor.black.myColor
        }
}
