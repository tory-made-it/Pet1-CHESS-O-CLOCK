//
//  ViewController.swift
//  Chess Clock
//
//  Created by Владелец on 25.09.2025.
//

import UIKit

class ViewController: UIViewController {

    let chessOclockLabel = BottomAlignedLabel()
    let newGameButton = UIButton()
    let settingsButton = UIButton()
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = currentSubColor
        
        
        chessOclockLabel.frame = CGRect(x: 0, y: 0, width: view.frame.width, height: view.frame.height / 3)
        chessOclockLabel.backgroundColor = currentMainColor
        chessOclockLabel.text = "CHESS O'CLOCK"
        chessOclockLabel.textAlignment = .center
        //chessOclockLabel.numberOfLines = 0 //Включает перенос на другую строку
        chessOclockLabel.textColor = .white
        chessOclockLabel.font = UIFont.systemFont(ofSize: 44, weight: .bold)
        view.addSubview(chessOclockLabel)
        
        
        newGameButton.frame = CGRect(x: 0, y: view.frame.height * 2 / 3 - view.frame.height / 10, width: view.frame.width, height: view.frame.height / 10)
        newGameButton.backgroundColor = currentMainColor
        newGameButton.setTitle("NEW GAME", for: .normal)
        newGameButton.titleLabel?.textColor = .white
        //newGameButton.titleLabel?.textAlignment = .center
        newGameButton.titleLabel?.font = UIFont.systemFont(ofSize: 40, weight: .bold)
        view.addSubview(newGameButton)
        
        settingsButton.frame = CGRect(x: 0, y: view.frame.height * 2 / 3 + 1, width: view.frame.width, height: view.frame.height / 10)
        settingsButton.backgroundColor = currentMainColor
        settingsButton.setTitle("SETTINGS", for: .normal)
        settingsButton.titleLabel?.textColor = .white
        //settingsButton.titleLabel?.textAlignment = .center
        settingsButton.titleLabel?.font = UIFont.systemFont(ofSize: 40, weight: .bold)
        view.addSubview(settingsButton)
        
        settingsButton.addTarget(self, action: #selector(goOpenSettings), for: .touchUpInside)
        newGameButton.addTarget(self, action: #selector(start), for: .touchUpInside)
    }

    @objc func goOpenSettings() {
        let settingsViewController = SettingsView()
        navigationController?.pushViewController(settingsViewController, animated: false)
    }
    
    @objc func start() {
        let mainViewController = MainView()
        mainViewController.modalPresentationStyle = .fullScreen
        present(mainViewController, animated: true)
    }

}

