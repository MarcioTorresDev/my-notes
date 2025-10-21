//
//  HomeScreenViewController.swift
//  My Notes
//
//  Created by Márcio Torres on 11/10/25.
//

import UIKit
import FirebaseAuth

class HomeScreenViewController: UIViewController {
    
    // MARK: - Evita que o teclado cubra os campos na tela
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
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
        hideKeyboardWhenTappedAround()
        
        // Observadores do teclado
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
        
    }
    
    // MARK: - Setup Views
    
    private func setupViews() {
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(welcomehomeScreenLabel)
        
    }
    
    // MARK: - Setup Constraints
    
    private func setupConstraints() {
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        NSLayoutConstraint.activate([
            
            // welcomehomeScreenLabel
            welcomehomeScreenLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            welcomehomeScreenLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            welcomehomeScreenLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            welcomehomeScreenLabel.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
    
    // MARK: - Observadores do teclado
    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        scrollView.contentInset.bottom = keyboardFrame.height
    }
    
    @objc private func keyboardWillHide(_ notification: Notification) {
        scrollView.contentInset.bottom = 0
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
}






