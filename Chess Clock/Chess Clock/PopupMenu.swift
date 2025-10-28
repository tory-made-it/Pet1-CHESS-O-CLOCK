//
//  PopupMenu.swift
//  Chess Clock
//
//  Created by Владелец on 12.10.2025.
//

import UIKit

class PopupMenu: UIViewController {
    
    let menu = UIView()
    let resetButton = UIButton()
    let stopButton = UIButton()
    var autoClosing = UITapGestureRecognizer()

    override func viewDidLoad() {
        super.viewDidLoad()
                
        menu.backgroundColor = .black
        menu.layer.cornerRadius = 16
        menu.translatesAutoresizingMaskIntoConstraints = false
        
        
        stopButton.setImage(UIImage(systemName: "trash", withConfiguration: UIImage.SymbolConfiguration(pointSize: 50, weight: .bold)), for: .normal)
        stopButton.translatesAutoresizingMaskIntoConstraints = false
        stopButton.tintColor = .white
        
        resetButton.setImage(UIImage(systemName: "arrow.clockwise", withConfiguration: UIImage.SymbolConfiguration(pointSize: 50, weight: .bold)), for: .normal)
        resetButton.translatesAutoresizingMaskIntoConstraints = false
        resetButton.tintColor = .white
        
        view.addSubview(menu)
        menu.addSubview(stopButton)
        menu.addSubview(resetButton)
        
        NSLayoutConstraint.activate([
            menu.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            menu.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            menu.widthAnchor.constraint(equalToConstant: 160),
            menu.heightAnchor.constraint(equalToConstant: 90),
            
            stopButton.topAnchor.constraint(equalTo: menu.topAnchor, constant: 10),
            stopButton.centerXAnchor.constraint(equalTo: menu.centerXAnchor, constant: -35),
            
            resetButton.topAnchor.constraint(equalTo: menu.topAnchor, constant: 10),
            resetButton.centerXAnchor.constraint(equalTo: menu.centerXAnchor, constant: 35)
        ])
        
        autoClosing = UITapGestureRecognizer(target: self, action: #selector(backgroundTapped(_:)))
            autoClosing.cancelsTouchesInView = false
            view.addGestureRecognizer(autoClosing)
    }
    
    @objc func backgroundTapped(_ sender: UITapGestureRecognizer) {
        let local = sender.location(in: view)
        if !menu.frame.contains(local) {
            dismiss(animated: false)
        }
        
    }

}
