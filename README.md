# 📝 My Notes App

Aplicativo iOS desenvolvido totalmente em **View Code** com arquitetura **MVVM**, integração com **Firebase Authentication** e persistência planejada via **Core Data**.  
O projeto tem como foco praticar boas práticas de arquitetura e separação de responsabilidades em Swift.

---

## 🚀 Funcionalidades Principais

- Login e Cadastro de usuários via Firebase Authentication  
- Navegação entre telas utilizando **UINavigationController**  
- Alertas personalizados e limpeza automática dos campos após ações  
- Estrutura baseada em **MVVM** com injeção de dependência  
- Interface 100% construída em **View Code** sem Storyboard

---

## 🧠 Arquitetura: MVVM + Services

O projeto adota o padrão **MVVM (Model-View-ViewModel)** para garantir separação de responsabilidades e escalabilidade.

### 🔹 View
- `LoginViewController`
- `RegisterViewController`
- `HomeScreenViewController`

### 🔹 ViewModel
- `LoginViewModel` → autenticação do usuário
- `RegisterViewModel` → criação de conta

### 🔹 Model / Services
- `AuthService` → comunicação direta com o **FirebaseAuth**

---

## ⚙️ Fluxo de Autenticação

1. `LoginViewController` coleta e valida e-mail/senha  
2. `LoginViewModel` chama `authService.loginUser()`  
3. `AuthService` utiliza **FirebaseAuth**  
4. Sucesso → navega para `HomeScreenViewController`  
*(Cadastro usa `registerUser()` na mesma lógica.)*

---

## 📂 Estrutura de Pastas


MyNotesApp/
│
├── Model/
│ └── AuthService.swift
│
├── ViewModel/
│ ├── LoginViewModel.swift
│ └── RegisterViewModel.swift
│
├── View/
│ ├── LoginViewController.swift
│ ├── RegisterViewController.swift
│ └── HomeScreenViewController.swift
│
└── Resources/
├── Assets.xcassets
├── Info.plist
└── (futuro) CoreDataModel.xcdatamodeld


## 🧩 Papel do AppDelegate e SceneDelegate

- **AppDelegate.swift**: inicialização do app, configuração global e (se aplicável) `FirebaseApp.configure()`.  
- **SceneDelegate.swift**: define o `rootViewController` inicial (ex.: `LoginViewController` dentro de um `UINavigationController`) e gerencia estados da cena.

*(Arquivos não incluídos aqui; explicados para manter a documentação completa do ciclo de vida.)*

---

## 🧰 Tecnologias e Frameworks

- Swift 5.9  
- UIKit (View Code)  
- Firebase Authentication (SPM)  
- MVVM Architecture  
- Auto Layout (NSLayoutConstraint)  
- Async/Await + Result  
- (Futuro) Core Data

---

## 🧱 Principais Arquivos

| Arquivo | Função |
|---|---|
| `AuthService.swift` | Login e cadastro via FirebaseAuth |
| `LoginViewModel.swift` | Ponte entre Login VC e AuthService |
| `RegisterViewModel.swift` | Ponte entre Register VC e AuthService |
| `LoginViewController.swift` | Tela de login + navegação para Home |
| `RegisterViewController.swift` | Tela de cadastro + retorno ao Login |
| `HomeScreenViewController.swift` | Tela inicial pós-login |

---

## ⚙️ Como Executar

1. Clone:
   ```bash
   git clone git@github.com:SEU-USUARIO/my-notes.git

2. Abra no Xcode 15+:

open MyNotesApp.xcodeproj


3. Aguarde o SPM resolver os pacotes

4. Rode com Cmd + R


👨‍💻 Autor

Márcio Torres — iOS Developer
GitHub: https://github.com/marciotorres
Stack: UIKit | MVVM | View Code | Firebase

---

## 🪪 Licença

MIT

