//
//  RegisterViewController.swift
//  My Notes
//
//  Created by Márcio Torres on 22/09/25.
//

import UIKit
import FirebaseAuth

class RegisterViewController: UIViewController {
    
    // MARK: - Evita que o teclado cubra os campos na tela
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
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
        hideKeyboardWhenTappedAround()
        
        // Observadores do teclado
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
        
    }
    
    // MARK: - setup Views
    
    private func setupViews() {
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(registerLabel)
        contentView.addSubview(nameRegisterTextField)
        contentView.addSubview(birthdayRegisterTextField)
        contentView.addSubview(emailRegisterTextField)
        contentView.addSubview(passwordRegisterTextField)
        contentView.addSubview(saveButtonRegister)
        
    }
    
    // MARK: - setup Constraints
    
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
            
            // registerLabel
            registerLabel.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 30),
            registerLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            registerLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            registerLabel.heightAnchor.constraint(equalToConstant: 50),
            
            // nameRegisterTextField
            nameRegisterTextField.topAnchor.constraint(equalTo: registerLabel.bottomAnchor, constant: 20),
            nameRegisterTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            nameRegisterTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            nameRegisterTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // birthdayTextField
            birthdayRegisterTextField.topAnchor.constraint(equalTo: nameRegisterTextField.bottomAnchor, constant: 20),
            birthdayRegisterTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            birthdayRegisterTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            birthdayRegisterTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // emailRegisterTextField
            emailRegisterTextField.topAnchor.constraint(equalTo: birthdayRegisterTextField.bottomAnchor, constant: 20),
            emailRegisterTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            emailRegisterTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            emailRegisterTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // passwordRegisterTextField
            passwordRegisterTextField.topAnchor.constraint(equalTo: emailRegisterTextField.bottomAnchor, constant: 20),
            passwordRegisterTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            passwordRegisterTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            passwordRegisterTextField.heightAnchor.constraint(equalToConstant: 50),
            
            // saveButtonRegister
            saveButtonRegister.topAnchor.constraint(equalTo: passwordRegisterTextField.bottomAnchor, constant: 20),
            saveButtonRegister.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            saveButtonRegister.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            saveButtonRegister.heightAnchor.constraint(equalToConstant: 50),
            
            saveButtonRegister.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -32)

        ])
    }
    
    // MARK: - ConfigureActions
    
    private func configureActions() {
        saveButtonRegister.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)
    }
    
    // MARK: - Ações
    
    @objc private func saveButtonTapped() {
        guard let name = nameRegisterTextField.text, !name.isEmpty,
              let birthday = birthdayRegisterTextField.text, !birthday.isEmpty,
              let email = emailRegisterTextField.text, !email.isEmpty,
              let password = passwordRegisterTextField.text, !password.isEmpty else {
            showAlert(title: "Erro", message: "Preencha todos os campos")
            return
        }
        
        Task {
            let result = await viewModel.createAccount(email: email, password: password)
            
            DispatchQueue.main.async {
                switch result {
                case .success:
                    self.showAlert(title: "Sucesso", message: "Conta criada com sucesso") {
                        self.clearTextFields()
                        self.navigationController?.popViewController(animated: true)
                    }
                    
                case .failure(let error):
                    self.showAlert(title: "Erro", message: error.localizedDescription)
                }
            }
        }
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
        nameRegisterTextField.text = ""
        birthdayRegisterTextField.text = ""
        emailRegisterTextField.text = ""
        passwordRegisterTextField.text = ""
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


