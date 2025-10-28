//
//  TimeSwitch.swift
//  Chess Clock
//
//  Created by Владелец on 07.10.2025.
//

import Foundation

enum TimeSwitch: Int {
    case one = 60
    case three = 180
    case five = 300
    case ten = 600
}

var currentTime = TimeSwitch.three.rawValue
var recurrentTime = TimeSwitch.three.rawValue
var currentTitle = "3:00" //DateFormatter mb?

extension SettingsView {
    
    @objc func oneMinute() {
        currentTime = TimeSwitch.one.rawValue
        recurrentTime = TimeSwitch.one.rawValue
        currentTitle = "1:00"
    }
    
    @objc func threeMinutes() {
        currentTime = TimeSwitch.three.rawValue
        recurrentTime = TimeSwitch.three.rawValue
        currentTitle = "3:00"
    }
    
    @objc func fiveMinutes() {
        currentTime = TimeSwitch.five.rawValue
        recurrentTime = TimeSwitch.five.rawValue
        currentTitle = "5:00"
    }
    
    @objc func tenMinutes() {
        currentTime = TimeSwitch.ten.rawValue
        recurrentTime = TimeSwitch.ten.rawValue
        currentTitle = "10:00"
    }
    
    @objc func showTime() {
        let vc = CustomTime()
        vc.modalPresentationStyle = .formSheet
        vc.onTimeSelected = { totalSeconds in
            currentTime = totalSeconds.0
            recurrentTime = totalSeconds.1
            currentTitle = "--:--" //DateFormatter mb?
        }
        present(vc, animated: true)
    }
}




//Кнопка паузы
//Половина плейлиста с архитектурой

