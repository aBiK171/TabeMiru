//
//  LoginController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 18/08/26.
//

import UIKit

final class LoginController: UIViewController {
    
    // MARK: - UI
    
    private let backgroundImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "restaurantBg")
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let darkOverlayView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.25)
        return view
    }()
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "restaurantLogo")
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let formContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.white.withAlphaComponent(0.94)
        view.layer.cornerRadius = 28
        return view
    }()
    
    private let usernameTextField: UITextField = {
        let textField = UITextField()
        
        textField.placeholder = "Username"
        textField.borderStyle = .roundedRect
        
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        
        textField.font = .systemFont(
            ofSize: 17,
            weight: .regular
        )
        
        textField.textColor = .black
        textField.tintColor = UIColor(
            red: 0.60,
            green: 0.31,
            blue: 0.02,
            alpha: 1
        )
        
        textField.backgroundColor = .white
        
        return textField
    }()
    
    private let passwordTextField: UITextField = {
        let textField = UITextField()
        
        textField.placeholder = "Password"
        textField.borderStyle = .roundedRect
        
        textField.isSecureTextEntry = true
        
        textField.font = .systemFont(
            ofSize: 17,
            weight: .regular
        )
        
        textField.textColor = .black
        textField.tintColor = UIColor(
            red: 0.60,
            green: 0.31,
            blue: 0.02,
            alpha: 1
        )
        
        textField.backgroundColor = .white
        
        return textField
    }()
    
    private let loginButton: UIButton = {
        let button = UIButton(type: .system)
        
        button.setTitle(
            "Login",
            for: .normal
        )
        
        button.titleLabel?.font = .systemFont(
            ofSize: 19,
            weight: .bold
        )
        
        button.setTitleColor(
            .white,
            for: .normal
        )
        
        button.backgroundColor = UIColor(
            red: 0.60,
            green: 0.31,
            blue: 0.02,
            alpha: 1
        )
        
        button.layer.cornerRadius = 18
        
        return button
    }()
    
    
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(
            style: .medium
        )
        
        indicator.color = .white
        indicator.hidesWhenStopped = true
        
        return indicator
    }()
    
    private let signupButton: UIButton = {
        let button = UIButton(type: .system)

        let text = NSMutableAttributedString(
            string: "Don't have an account? "
        )

        text.addAttributes(
            [
                .foregroundColor: UIColor.white,
                .font: UIFont.systemFont(ofSize: 16, weight: .medium)
            ],
            range: NSRange(location: 0, length: text.length)
        )

        let signUpText = NSAttributedString(
            string: "Sign Up",
            attributes: [
                .foregroundColor: UIColor.systemOrange,
                .font: UIFont.systemFont(ofSize: 16, weight: .semibold)
            ]
        )

        text.append(signUpText)

        button.setAttributedTitle(
            text,
            for: .normal
        )

        return button
    }()
    
    // MARK: - Properties
    
    private let networkService = NetworkService()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {

        super.viewDidLoad()

        setupUI()

        setupActions()

        let tapGesture = UITapGestureRecognizer(

            target: self,

            action: #selector(dismissKeyboard)

        )

        view.addGestureRecognizer(tapGesture)

    }
    
    // MARK: - Keyboard

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        
        // MARK: Background
        
        view.addSubview(backgroundImageView)
        
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(
                equalTo: view.topAnchor
            ),
            
            backgroundImageView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            
            backgroundImageView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            
            backgroundImageView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            )
        ])
        
        // MARK: Overlay
        
        view.addSubview(darkOverlayView)
        
        darkOverlayView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            darkOverlayView.topAnchor.constraint(
                equalTo: view.topAnchor
            ),
            
            darkOverlayView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            
            darkOverlayView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            
            darkOverlayView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            )
        ])
        
        // MARK: Logo
        
        view.addSubview(logoImageView)
        
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 25
            ),
            
            logoImageView.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            
            logoImageView.leadingAnchor.constraint(
                greaterThanOrEqualTo: view.leadingAnchor,
                constant: 40
            ),
            
            logoImageView.trailingAnchor.constraint(
                lessThanOrEqualTo: view.trailingAnchor,
                constant: -40
            ),
            
            logoImageView.heightAnchor.constraint(
                equalToConstant: 250
            )
        ])
        
        // MARK: Form Container
        
        view.addSubview(formContainerView)
        
        formContainerView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            formContainerView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),
            
            formContainerView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            ),
            
            formContainerView.topAnchor.constraint(
                equalTo: logoImageView.bottomAnchor,
                constant: 5
            )
        ])
        
        // MARK: Form Stack
        
        let stackView = UIStackView(
            arrangedSubviews: [
                usernameTextField,
                passwordTextField,
                loginButton
            ]
        )
        
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.alignment = .fill
        
        formContainerView.addSubview(stackView)
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            stackView.topAnchor.constraint(
                equalTo: formContainerView.topAnchor,
                constant: 38
            ),
            
            stackView.leadingAnchor.constraint(
                equalTo: formContainerView.leadingAnchor,
                constant: 24
            ),
            
            stackView.trailingAnchor.constraint(
                equalTo: formContainerView.trailingAnchor,
                constant: -24
            ),
            
            stackView.bottomAnchor.constraint(
                equalTo: formContainerView.bottomAnchor,
                constant: -28
            ),
            
            usernameTextField.heightAnchor.constraint(
                equalToConstant: 70
            ),
            
            passwordTextField.heightAnchor.constraint(
                equalToConstant: 70
            ),
            
            loginButton.heightAnchor.constraint(
                equalToConstant: 70
            )
        ])
        
        // MARK: Activity Indicator
        
        loginButton.addSubview(activityIndicator)
        
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            activityIndicator.centerYAnchor.constraint(
                equalTo: loginButton.centerYAnchor
            ),
            
            activityIndicator.trailingAnchor.constraint(
                equalTo: loginButton.trailingAnchor,
                constant: -25
            )
        ])
        
        // MARK: Sign Up
        
        view.addSubview(signupButton)
        
        signupButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            signupButton.topAnchor.constraint(
                equalTo: formContainerView.bottomAnchor,
                constant: 30
            ),
            
            signupButton.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            
            signupButton.bottomAnchor.constraint(
                lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -20
            )
        ])
    }
    
    // MARK: - Actions
    
    private func setupActions() {
        
        loginButton.addTarget(
            self,
            action: #selector(loginTapped),
            for: .touchUpInside
        )
        
        signupButton.addTarget(
            self,
            action: #selector(signupTapped),
            for: .touchUpInside
        )
    }
    
    // MARK: - Login
    
    @objc private func loginTapped() {
        
        guard let username = usernameTextField.text,
              !username.isEmpty else {
            
            showError("Enter username")
            return
        }
        
        guard let password = passwordTextField.text,
              !password.isEmpty else {
            
            showError("Enter password")
            return
        }
        
        loginButton.isEnabled = false
        loginButton.alpha = 0.7
        
        activityIndicator.startAnimating()
        
        Task {
            
            do {
                
                let response = try await networkService.login(
                    username: username,
                    password: password
                )
                
                SessionManager.shared.saveSession(
                    token: response.token,
                    userID: response.userID,
                    username: response.username,
                    name: response.name,
                    email: response.email
                )
                
                
                await MainActor.run {
                    self.openHome()
                }
                
            } catch {
                
            
                
                await MainActor.run {
                    
                    self.loginButton.isEnabled = true
                    self.loginButton.alpha = 1
                    self.activityIndicator.stopAnimating()
                    
                    if let networkError = error as? NetworkError {
                        
                        switch networkError {
                            
                        case .unauthorized:
                            self.showError(
                                "Invalid username or password"
                            )
                            
                        case .notFound:
                            self.showError(
                                "Server endpoint not found"
                            )
                            
                        case .badResponse:
                            self.showError(
                                "Invalid server response"
                            )
                            
                        case .serverError(let message):
                            self.showError(message)
                        }
                        
                    } else {
                        
                        self.showError(
                            "Something went wrong"
                        )
                    }
                }
            }
        }
    }
    
    // MARK: - Sign Up
    
    @objc private func signupTapped() {
        
        let controller = SignUpController()
        
        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }
    
    // MARK: - Navigation
    
    private func openHome() {
        
        let tabBarController = TabBarController()
        
        guard let window = view.window else {
            return
        }
        
        UIView.transition(
            with: window,
            duration: 0.3,
            options: .transitionCrossDissolve,
            animations: {
                window.rootViewController =
                    tabBarController
            },
            completion: nil
        )
    }
    
    // MARK: - Alert
    
    private func showError(
        _ message: String
    ) {
        
        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )
        
        alert.addAction(
            UIAlertAction(
                title: "OK",
                style: .default
            )
        )
        
        present(
            alert,
            animated: true
        )
    }
}
