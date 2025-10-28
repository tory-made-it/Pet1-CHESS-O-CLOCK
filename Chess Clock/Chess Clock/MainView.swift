//
//  MainView.swift
//  Chess Clock
//
//  Created by Владелец on 02.10.2025.
//

import UIKit

class MainView: UIViewController {
    
    let oneSide = UIButton()
    let twoSide = UIButton()
    
    var oneConstraint: NSLayoutConstraint!
    var twoConstraint: NSLayoutConstraint!
    
    var timer: Timer?
    
    let pauseButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        twoSide.backgroundColor = currentSubColor
        twoSide.setTitle(currentTitle, for: .normal)
        twoSide.titleLabel?.font = UIFont.systemFont(ofSize: 100, weight: .bold)
        view.addSubview(twoSide)
        twoSide.addTarget(self, action: #selector(twoSize), for: .touchUpInside)
        twoSide.addTarget(self, action: #selector(startOneTimer), for: .touchUpInside)
        twoSide.translatesAutoresizingMaskIntoConstraints = false
        twoSide.contentVerticalAlignment = .top
        
        
        oneSide.backgroundColor = currentMainColor
        oneSide.setTitle(currentTitle, for: .normal)
        oneSide.titleLabel?.font = UIFont.systemFont(ofSize: 100, weight: .bold)
        view.addSubview(oneSide)
        oneSide.addTarget(self, action: #selector(oneSize), for: .touchUpInside)
        oneSide.addTarget(self, action: #selector(startTwoTimer), for: .touchUpInside)
        oneSide.translatesAutoresizingMaskIntoConstraints = false
        oneSide.contentVerticalAlignment = .top
        oneSide.transform = CGAffineTransform(scaleX: -1, y: -1)
        
        
        twoConstraint = twoSide.heightAnchor.constraint(equalToConstant: view.frame.height / 2)
        oneConstraint = oneSide.heightAnchor.constraint(equalToConstant: view.frame.height / 2)
        
        
        pauseButton.setImage(UIImage(systemName: "pause.fill", withConfiguration: UIImage.SymbolConfiguration(pointSize: 50, weight: .bold)), for: .normal)
        pauseButton.tintColor = .white
        pauseButton.translatesAutoresizingMaskIntoConstraints = false
        pauseButton.addTarget(self, action: #selector(showMenu), for: .touchUpInside)
        view.addSubview(pauseButton)
        
        
        NSLayoutConstraint.activate([
            oneSide.leftAnchor.constraint(equalTo: view.leftAnchor),
            oneSide.topAnchor.constraint(equalTo: view.topAnchor),
            oneSide.widthAnchor.constraint(equalToConstant: view.frame.width),
            oneConstraint,
            
            twoSide.leftAnchor.constraint(equalTo: view.leftAnchor),
            twoSide.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            twoSide.widthAnchor.constraint(equalToConstant: view.frame.width),
            twoConstraint,
            
            pauseButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 20),
            pauseButton.topAnchor.constraint(equalTo: view.topAnchor, constant: 40),
            pauseButton.widthAnchor.constraint(equalToConstant: 50),
            pauseButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    @objc func oneSize() {
        twoConstraint.constant = view.frame.height * 2 / 3
        oneConstraint.constant = view.frame.height / 3
        oneSide.isEnabled = false
        twoSide.isEnabled = true
        twoSide.backgroundColor = currentMainColor
        oneSide.backgroundColor = currentSubColor
        
        UIView.animate(withDuration: 0.5) {
            self.view.layoutIfNeeded()
        }
    }
    
    @objc func twoSize() {
        oneConstraint.constant = view.frame.height * 2 / 3
        twoConstraint.constant = view.frame.height / 3
        twoSide.isEnabled = false
        oneSide.isEnabled = true
        oneSide.backgroundColor = currentMainColor
        twoSide.backgroundColor = currentSubColor
        
        UIView.animate(withDuration: 0.5) {
            self.view.layoutIfNeeded()
        }
    }
    
    @objc func startTwoTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true, block: { [weak self] _ in
            guard let self = self else { return }
        
            let zeroes = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
            
            if recurrentTime > 0 {
                recurrentTime -= 1
                let min = String(recurrentTime / 60)
                let sec = String(recurrentTime % 60)
                if zeroes.contains(recurrentTime % 60) {
                    twoSide.setTitle("\(min)" + ":0" + "\(sec)", for: .normal) //DateFormatter mb?

                } else {
                    twoSide.setTitle("\(min)" + ":" + "\(sec)", for: .normal)
                }
            } else {
                timer?.invalidate()
                twoSide.isEnabled = false
            }
        })
    }
    
    @objc func startOneTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true, block: { [weak self] _ in
            guard let self = self else { return }
        
            let zeroes = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
            
            if currentTime > 0 {
                currentTime -= 1
                let min = String(currentTime / 60)
                let sec = String(currentTime % 60)
                if zeroes.contains(currentTime % 60) {
                    oneSide.setTitle("\(min)" + ":0" + "\(sec)", for: .normal)

                } else {
                    oneSide.setTitle("\(min)" + ":" + "\(sec)", for: .normal)
                }
            } else {
                timer?.invalidate()
                oneSide.isEnabled = false
            }
        })
    }
    
    @objc func showMenu() {
        timer?.invalidate()
        let popup = PopupMenu()
        popup.modalPresentationStyle = .overCurrentContext
        popup.modalTransitionStyle = .crossDissolve
        present(popup, animated: false)
    }
}
