//
//  CustomTime.swift
//  Chess Clock
//
//  Created by Владелец on 09.10.2025.
//

import UIKit

class CustomTime: UIViewController { //В стиле уведомления в следующий раз
    
    var onTimeSelected: (((Int, Int)) -> ())? //колбэк для передачи данных
    
    let minutesOneField = UITextField()
    let secondsOneField = UITextField()
    let minutesTwoField = UITextField()
    let secondsTwoField = UITextField()
    let saveButton = UIButton()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white.withAlphaComponent(0.75)
        view.layer.cornerRadius = 16
        
        setupUI()
    }
    
    func setupUI() {
        minutesOneField.placeholder = "Минуты"
        minutesOneField.borderStyle = .roundedRect
        minutesOneField.keyboardType = .numberPad
        minutesOneField.translatesAutoresizingMaskIntoConstraints = false
        
        
        secondsOneField.placeholder = "Секунды"
        secondsOneField.borderStyle = .roundedRect
        secondsOneField.keyboardType = .numberPad
        secondsOneField.translatesAutoresizingMaskIntoConstraints = false
        
        
        minutesTwoField.placeholder = "Минуты"
        minutesTwoField.borderStyle = .roundedRect
        minutesTwoField.keyboardType = .numberPad
        minutesTwoField.translatesAutoresizingMaskIntoConstraints = false
        
        
        secondsTwoField.placeholder = "Секунды"
        secondsTwoField.borderStyle = .roundedRect
        secondsTwoField.keyboardType = .numberPad
        secondsTwoField.translatesAutoresizingMaskIntoConstraints = false
        
        
        saveButton.setTitle("Сохранить", for: .normal)
        saveButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        saveButton.backgroundColor = .systemBlue
        saveButton.tintColor = .white
        saveButton.layer.cornerRadius = 10
        saveButton.translatesAutoresizingMaskIntoConstraints = false
        saveButton.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
        
        view.addSubview(minutesOneField)
        view.addSubview(secondsOneField)
        view.addSubview(minutesTwoField)
        view.addSubview(secondsTwoField)
        view.addSubview(saveButton)
        
        NSLayoutConstraint.activate([
            minutesOneField.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -70),
            minutesOneField.topAnchor.constraint(equalTo: view.topAnchor, constant: 100),
            minutesOneField.widthAnchor.constraint(equalToConstant: 120),
            
            
            secondsOneField.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -70),
            secondsOneField.topAnchor.constraint(equalTo: minutesOneField.bottomAnchor, constant: 20),
            secondsOneField.widthAnchor.constraint(equalToConstant: 120),
            
            
            minutesTwoField.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 70),
            minutesTwoField.topAnchor.constraint(equalTo: view.topAnchor, constant: 100),
            minutesTwoField.widthAnchor.constraint(equalToConstant: 120),
            
            
            secondsTwoField.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 70),
            secondsTwoField.topAnchor.constraint(equalTo: minutesTwoField.bottomAnchor, constant: 20),
            secondsTwoField.widthAnchor.constraint(equalToConstant: 120),
            
            
            saveButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            saveButton.widthAnchor.constraint(equalToConstant: 140),
            saveButton.heightAnchor.constraint(equalToConstant: 44),
            saveButton.bottomAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    @objc func saveTapped() {
        let minutesOne = Int(minutesOneField.text ?? "0") ?? 0
        let secondsOne = Int(secondsOneField.text ?? "0") ?? 0
        let totalOne = minutesOne * 60 + secondsOne
        
        let minutesTwo = Int(minutesTwoField.text ?? "0") ?? 0
        let secondsTwo = Int(secondsTwoField.text ?? "0") ?? 0
        let totalTwo = minutesTwo * 60 + secondsTwo
        
        onTimeSelected?((totalOne, totalTwo))
        dismiss(animated: true)
    }
}
