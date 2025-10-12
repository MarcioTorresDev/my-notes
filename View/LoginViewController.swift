//
//  LoginViewController.swift
//  My Notes
//
//  Created by Márcio Torres on 21/09/25.
//

import UIKit
import FirebaseAuth

class LoginViewController: UIViewController {
    
    // MARK: - Instância da LoginViewModel
    
    private let viewModel = LoginViewModel()
    
    // MARK: - Elementos
    
    // welcomeLabel
    private let welcomeLabel: UILabel = {
        let label = UILabel()
        label.text = "Bem vindo ao My Notes"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // loginLabel
    private let loginLabel: UILabel = {
        let label = UILabel()
        label.text = "Faça seu Login"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 17, weight: .regular)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // emailTextField
    private let emailTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Digite seu E-mail"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocapitalizationType = .none
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    // passwordTExtField
    private let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Digite sua senha"
        textField.borderStyle = .roundedRect
        textField.isSecureTextEntry = true
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    // loginButton
    private let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle( "Entrar", for: .normal)
        button.setTitleColor( .white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // registerLabel
    private let registerLabel: UILabel = {
        let label = UILabel()
        label.text = "Não possui uma conta?"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // registerButton
    private let registerButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle( "Cadastre-se", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .medium)
        button.titleLabel?.textColor = .systemBlue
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
    
    // MARK: - Setup Views
    
    private func setupViews() {
        view.addSubview(welcomeLabel)
        view.addSubview(loginLabel)
        view.addSubview(emailTextField)
        view.addSubview(passwordTextField)
        view.addSubview(loginButton)
        view.addSubview(registerLabel)
        view.addSubview(registerButton)
    }
    
    // MARK: - Setup Constraints
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            // welcomeLabel
            welcomeLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
            welcomeLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            welcomeLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            welcomeLabel.heightAnchor.constraint(equalToConstant: 32),
            
            // loginLabel
            loginLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 16),
            loginLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            loginLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            loginLabel.heightAnchor.constraint(equalToConstant: 24),
            
            // emailTextField
            emailTextField.topAnchor.constraint(equalTo: loginLabel.bottomAnchor, constant: 16),
            emailTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            emailTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            emailTextField.heightAnchor.constraint(equalToConstant: 48),
            
            // passwordTextField
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 16),
            passwordTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            passwordTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            passwordTextField.heightAnchor.constraint(equalToConstant: 48),
            
            // loginButton
            loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 32),
            loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            loginButton.heightAnchor.constraint(equalToConstant: 48),
            
            // registerLabel
            registerLabel.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 16),
            registerLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            registerLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            registerLabel.heightAnchor.constraint(equalToConstant: 24),
            
            // registerButton
            registerButton.topAnchor.constraint(equalTo: registerLabel.bottomAnchor, constant: 8),
            registerButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            registerButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            registerButton.heightAnchor.constraint(equalToConstant: 24),
        ])
    }
    
    // MARK: - Configure Actions
    
    private func configureActions() {
        loginButton.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        registerButton.addTarget(self, action: #selector(registerButtonTapped), for: .touchUpInside)
    }
    
    // MARK: - Ações
    
    // Botão de login
    @objc private func loginButtonTapped() {
        guard let email = emailTextField.text, !email.isEmpty,
              let password = passwordTextField.text, !password.isEmpty else {
            showAlert(title: "Atenção", message: "Preencha todos os campos!")
            return
        }
        
        Task {
            let result = await viewModel.accessAccount(email: email, password: password)
            switch result {
            case .success:
                DispatchQueue.main.async {
                    self.showAlert(title: "Sucesso", message: "Login realizado com sucesso!") {
                        self.clearFields()
                        let homeVC = HomeScreenViewController()
                        self.navigationController?.pushViewController(homeVC, animated: true)
                    }
                }
            case .failure(let error):
                DispatchQueue.main.async {
                    self.showAlert(title: "Erro", message: error.localizedDescription)
                }
            }
        }
    }
    
    @objc private func registerButtonTapped() {
        let registerVC = RegisterViewController()
        navigationController?.pushViewController(registerVC, animated: true)
    }
    
    // MARK: - Funções Auxiliares
    
    /// Exibe alertas com opção de executar ação após o toque em "OK"
    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        })
        present(alert, animated: true)
    }
    
    /// Limpa os campos de texto
    private func clearFields() {
        emailTextField.text = ""
        passwordTextField.text = ""
    }
}
