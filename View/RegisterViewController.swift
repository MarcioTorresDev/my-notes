//
//  RegisterViewController.swift
//  My Notes
//
//  Created by Márcio Torres on 22/09/25.
//

import UIKit
import FirebaseAuth

class RegisterViewController: UIViewController {
    
    // MARK: - Elementos de UI
    
    // registerLabel
    private let registerLabel: UILabel = {
        let label = UILabel()
        label.text = "Faça seu cadastro"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // nameRegisterTextField
    private let nameRegisterTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Digite seu nome"
        textField.borderStyle = .roundedRect
        textField.autocapitalizationType = .words
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    // birthdayTextField
    private let birthdayTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Digite sua data de nascimento"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    // emailRegisterTextField
    private let emailRegisterTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Digite seu e-mail"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocapitalizationType = .none
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    // passwordRegisterTextField
    private let passwordRegisterTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Digite sua senha"
        textField.borderStyle = .roundedRect
        textField.isSecureTextEntry = true
        textField.textContentType = .oneTimeCode
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    // saveButtonRegister
    private let saveButtonRegister: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle( "Cadastrar", for: .normal)
        button.backgroundColor = .systemBlue
        button.tintColor = .white
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // MARK: - Ciclo de vida
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        
        setupViews()
        setupConstraints()
        
    }
    
    // MARK: - setup Views
    
    private func setupViews() {
        view.addSubview(registerLabel)
        view.addSubview(nameRegisterTextField)
        view.addSubview(birthdayTextField)
        view.addSubview(emailRegisterTextField)
        view.addSubview(passwordRegisterTextField)
        view.addSubview(saveButtonRegister)
        
    }
    
    // MARK: - setup Constraints
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            // registerLabel
            registerLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            registerLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            registerLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            registerLabel.heightAnchor.constraint(equalToConstant: 50),
            
            // nameRegisterTextField
            nameRegisterTextField.topAnchor.constraint(equalTo: registerLabel.bottomAnchor, constant: 20),
            nameRegisterTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            nameRegisterTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            nameRegisterTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // birthdayTextField
            birthdayTextField.topAnchor.constraint(equalTo: nameRegisterTextField.bottomAnchor, constant: 20),
            birthdayTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            birthdayTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            birthdayTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // emailRegisterTextField
            emailRegisterTextField.topAnchor.constraint(equalTo: birthdayTextField.bottomAnchor, constant: 20),
            emailRegisterTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            emailRegisterTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            emailRegisterTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // passwordRegisterTextField
            passwordRegisterTextField.topAnchor.constraint(equalTo: emailRegisterTextField.bottomAnchor, constant: 20),
            passwordRegisterTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            passwordRegisterTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            passwordRegisterTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // saveButtonRegister
            saveButtonRegister.topAnchor.constraint(equalTo: passwordRegisterTextField.bottomAnchor, constant: 20),
            saveButtonRegister.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            saveButtonRegister.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            saveButtonRegister.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
    
}
