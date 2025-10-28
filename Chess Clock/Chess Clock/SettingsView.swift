//
//  SettingsView.swift
//  Chess Clock
//
//  Created by Владелец on 25.09.2025.
//

import UIKit

class SettingsView: UIViewController {
    
    let background = UIView()
    
    let time1 = UIButton()
    let time3 = UIButton()
    let time5 = UIButton()
    let time10 = UIButton()
    let custom = UIButton()
    
    let redButton = UIButton()
    let greenButton = UIButton()
    let blueButton = UIButton()
    let blackButton = UIButton()
    
    let xMove: CGFloat = 100
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        background.backgroundColor = currentSubColor
        background.frame = view.frame
        view.addSubview(background)
        
        title = "Settings"
        navigationItem.hidesBackButton = true
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .reply, target: self, action: #selector(backButton))
        
        timeButtonCreator(time1, "1:1")
        timeButtonCreator(time3, "3:3")
        timeButtonCreator(time5, "5:5")
        timeButtonCreator(time10, "10:10")
        
        custom.backgroundColor = currentMainColor
        custom.setTitle("Custom", for: .normal)
        custom.titleLabel?.font = UIFont.systemFont(ofSize: 45, weight: .bold)
        custom.frame = CGRect(x: 0, y: view.frame.width + xMove + 2, width: view.frame.width, height: view.frame.width / 2)
        view.addSubview(custom)
        
        time1.addTarget(self, action: #selector(oneMinute), for: .touchUpInside)
        time3.addTarget(self, action: #selector(threeMinutes), for: .touchUpInside)
        time5.addTarget(self, action: #selector(fiveMinutes), for: .touchUpInside)
        time10.addTarget(self, action: #selector(tenMinutes), for: .touchUpInside)
        custom.addTarget(self, action: #selector(showTime), for: .touchUpInside)

                
        colorButtonCreator(redButton, MainColor.red.myColor)
        colorButtonCreator(greenButton, MainColor.green.myColor)
        colorButtonCreator(blueButton, MainColor.blue.myColor)
        colorButtonCreator(blackButton, MainColor.black.myColor)
        
        
        redButton.addTarget(self, action: #selector(setRed), for: .touchUpInside)
        greenButton.addTarget(self, action: #selector(setGreen), for: .touchUpInside)
        blueButton.addTarget(self, action: #selector(setBlue), for: .touchUpInside)
        blackButton.addTarget(self, action: #selector(setBlack), for: .touchUpInside)
        
        let stack = UIStackView(arrangedSubviews: [time1, time3])
        stack.axis = .horizontal
        stack.spacing = 1
        view.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.topAnchor, constant: xMove),
        ])
        
        let stack2 = UIStackView(arrangedSubviews: [time5, time10])
        stack2.axis = .horizontal
        stack2.spacing = 1
        view.addSubview(stack2)
        stack2.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack2.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.width / 2 + xMove + 1),
        ])
        
        let colorStack = UIStackView(arrangedSubviews: [redButton, greenButton, blueButton, blackButton])
        colorStack.axis = .horizontal
        colorStack.spacing = 0
        view.addSubview(colorStack)
        colorStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            colorStack.topAnchor.constraint(equalTo: view.topAnchor, constant: view.frame.width * 1.5 + xMove + 3),
        ])
    }
    
    func timeButtonCreator(_ name: UIButton, _ text: String) {
        name.backgroundColor = currentMainColor
        name.setTitle(text, for: .normal)
        name.titleLabel?.font = UIFont.systemFont(ofSize: 45, weight: .bold)
        name.translatesAutoresizingMaskIntoConstraints = false
        name.widthAnchor.constraint(equalToConstant: view.frame.width / 2).isActive = true
        name.heightAnchor.constraint(equalToConstant: view.frame.width / 2).isActive = true
    }
    
    func colorButtonCreator(_ name: UIButton, _ color: UIColor) {
        name.backgroundColor = color
        name.translatesAutoresizingMaskIntoConstraints = false
        name.widthAnchor.constraint(equalToConstant: view.frame.width / 4).isActive = true
        name.heightAnchor.constraint(equalToConstant: view.frame.width / 4).isActive = true
    }
    
    @objc func backButton() {
        navigationController?.popViewController(animated: true)
    }
    
}
