//
//  LoginViewController.swift
//  My Notes
//
//  Created by Márcio Torres on 21/09/25.
//

import UIKit
import FirebaseAuth

class LoginViewController: UIViewController {
    
    // MARK: - Evita que o teclado cubra os campos na tela
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    // MARK: - Instância da ViewModel
    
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
        hideKeyboardWhenTappedAround()
        
        // Observadores do teclado 
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
        
    }
    
    // MARK: - Setup Views
    
    private func setupViews() {
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(welcomeLabel)
        contentView.addSubview(loginLabel)
        contentView.addSubview(emailTextField)
        contentView.addSubview(passwordTextField)
        contentView.addSubview(loginButton)
        contentView.addSubview(registerLabel)
        contentView.addSubview(registerButton)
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
        
        // welcomeLabel
        welcomeLabel.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 32),
        welcomeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
        welcomeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),
        welcomeLabel.heightAnchor.constraint(equalToConstant: 32),
        
        // loginLabel
        loginLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 16),
        loginLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
        loginLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),
        loginLabel.heightAnchor.constraint(equalToConstant: 24),
        
        // emailTextField
        emailTextField.topAnchor.constraint(equalTo: loginLabel.bottomAnchor, constant: 16),
        emailTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
        emailTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),
        emailTextField.heightAnchor.constraint(equalToConstant: 48),
        
        // passwordTextField
        passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 16),
        passwordTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
        passwordTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),
        passwordTextField.heightAnchor.constraint(equalToConstant: 48),
        
        // loginButton
        loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 32),
        loginButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
        loginButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),
        loginButton.heightAnchor.constraint(equalToConstant: 48),
        
        // registerLabel
        registerLabel.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 16),
        registerLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
        registerLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),
        registerLabel.heightAnchor.constraint(equalToConstant: 24),
        
        // registerButton
        registerButton.topAnchor.constraint(equalTo: registerLabel.bottomAnchor, constant: 8),
        registerButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
        registerButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),
        registerButton.heightAnchor.constraint(equalToConstant: 24),
        
        registerButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -32)
        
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
            showAlert(title: "Erro", message: "Preencha todos os campos")
            return
        }
        
        Task {
            let result = await viewModel.accessAccount(email: email, password: password)
            
            DispatchQueue.main.async {
                switch result {
                case .success:
                    self.showAlert(title: "Sucesso", message: "Login realizado com sucesso") {
                        self.clearTextFields()
                        let homeVC = HomeScreenViewController()
                        self.navigationController?.pushViewController(homeVC, animated: true)
                    }
                    
                case .failure(let error):
                    self.showAlert(title: "Erro", message: error.localizedDescription)
                }
            }
        }
    }
    
    // Botão de cadastre-se
    @objc private func registerButtonTapped() {
        let result = RegisterViewController()
        navigationController?.pushViewController(result, animated: true)
    }
    
    
    // MARK: - Funções auxiliares
    
    // Alerta
    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completion?() })
        present(alert, animated: true)
    }
    
    // Limpa os campos
    private func clearTextFields() {
        emailTextField.text = ""
        passwordTextField.text = ""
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


