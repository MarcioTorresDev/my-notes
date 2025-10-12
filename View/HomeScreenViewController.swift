//
//  HomeScreenViewController.swift
//  My Notes
//
//  Created by Márcio Torres on 11/10/25.
//

import UIKit
import FirebaseAuth

class HomeScreenViewController: UIViewController {
    
    // MARK: - Elementos de UI
    
    private let welcomehomeScreenLabel: UILabel = {
        let label = UILabel()
        label.text = "Bem-vindo ao My Notes!"
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Ciclo de vida
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        
        setupViews()
        setupConstraints()
    }
    
    // MARK: - Setup Views
    
    private func setupViews() {
        view.addSubview(welcomehomeScreenLabel)
    }
    
    // MARK: - Setup Constraints
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            // welcomehomeScreenLabel
            welcomehomeScreenLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            welcomehomeScreenLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            welcomehomeScreenLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            welcomehomeScreenLabel.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
    
}


