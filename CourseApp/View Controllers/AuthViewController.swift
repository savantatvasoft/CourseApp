//
//  AuthViewController.swift
//  CourseApp
//
//  Created by MACM72 on 18/03/26.
//

import UIKit
import LocalAuthentication

class AuthViewController: UIViewController {

    // MARK: - UI Elements
    private let faceIDButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Face ID", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.backgroundColor = .darkGray
        btn.layer.cornerRadius = 10
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return btn
    }()

    private let nextButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Next", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.backgroundColor = .gray
        btn.layer.cornerRadius = 10
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
    }

    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = UIColor(white: 0.15, alpha: 1) // Charcoal gray

        let stack = UIStackView(arrangedSubviews: [faceIDButton, nextButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            faceIDButton.widthAnchor.constraint(equalToConstant: 150),
            nextButton.widthAnchor.constraint(equalToConstant: 150)
        ])

        // Button Actions
        faceIDButton.addTarget(self, action: #selector(faceIDTapped), for: .touchUpInside)
        nextButton.addTarget(self, action: #selector(nextTapped), for: .touchUpInside)
    }

    // MARK: - Actions
    @objc private func faceIDTapped() {
        authenticateUser()
    }

    @objc private func nextTapped() {
        navigateToHome()
    }

    // MARK: - Face ID Authentication
    private func authenticateUser() {
        let context = LAContext()
        var error: NSError?

        if context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) {

            let reason = "Unlock the app"

            context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason) { success, _ in

                DispatchQueue.main.async {
                    if success {
                        self.navigateToHome()
                    } else {
                        self.showRetry()
                    }
                }
            }
        } else {
            // Device does not support Face ID, fallback
            let alert = UIAlertController(title: "Not Available",
                                          message: "Face ID not available on this device.",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }
    }

    // MARK: - Retry Alert
    private func showRetry() {
        let alert = UIAlertController(title: "Authentication Failed",
                                      message: "Please try again.",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in
            self.authenticateUser()
        })
        self.present(alert, animated: true)
    }

    private func navigateToHome() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)

        guard let featuredVC = storyboard.instantiateViewController(withIdentifier: "FeaturedViewController") as? FeaturedViewController else {
            print("❌ Failed to find FeaturedViewController")
            return
        }

        let navController = UINavigationController(rootViewController: featuredVC)
        navController.modalPresentationStyle = .fullScreen
        self.view.window?.rootViewController = navController
        self.view.window?.makeKeyAndVisible()
        print("✅ Navigated to FeaturedViewController with navigation bar")
    }
}
