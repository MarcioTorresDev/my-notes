//
//  RegisterViewController.swift
//  My Notes
//
//  Created by Márcio Torres on 22/09/25.
//

import UIKit
import FirebaseAuth

class RegisterViewController: UIViewController {
    
    // MARK: - Instância da ViewModel
    
    private let viewModel = RegisterViewModel()
    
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
    private let birthdayRegisterTextField: UITextField = {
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
        configureActions()
    }
    
    // MARK: - setup Views
    
    private func setupViews() {
        view.addSubview(registerLabel)
        view.addSubview(nameRegisterTextField)
        view.addSubview(birthdayRegisterTextField)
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
            birthdayRegisterTextField.topAnchor.constraint(equalTo: nameRegisterTextField.bottomAnchor, constant: 20),
            birthdayRegisterTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            birthdayRegisterTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            birthdayRegisterTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // emailRegisterTextField
            emailRegisterTextField.topAnchor.constraint(equalTo: birthdayRegisterTextField.bottomAnchor, constant: 20),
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
    
    // MARK: - Configure Actions
    
    private func configureActions() {
        saveButtonRegister.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)
    }
    
    // MARK: - Ações
    @objc private func saveButtonTapped() {
        guard let name = nameRegisterTextField.text, !name.isEmpty,
              let birthday = birthdayRegisterTextField.text, !birthday.isEmpty,
              let email = emailRegisterTextField.text, !email.isEmpty,
              let password = passwordRegisterTextField.text, !password.isEmpty else {
            showAlert(title: "Atenção", message: "Preencha todos os campos")
            return
        }
        
        Task {
            let result = await viewModel.createAccount(email: email, password: password)
            switch result {
            case .success:
                DispatchQueue.main.async {
                    self.showAlert(title: "Sucesso", message: "Cadastro realizado com sucesso!") {
                        self.clearFields()
                        self.navigationController?.popViewController(animated: true)
                    }
                }
            case .failure(let error):
                DispatchQueue.main.async {
                    self.showAlert(title: "Erro", message: error.localizedDescription)
                }
            }
        }
    }
    
    // MARK: - Funções Auxiliares
    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        })
        present(alert, animated: true)
    }
    
    private func clearFields() {
        nameRegisterTextField.text = ""
        birthdayRegisterTextField.text = ""
        emailRegisterTextField.text = ""
        passwordRegisterTextField.text = ""
    }
}
