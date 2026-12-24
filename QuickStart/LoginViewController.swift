//
//  LoginViewController.swift
//  Quickstart
//
//  Created by Minhyuk Kim on 2021/11/26.
//

import UIKit
import SendBirdDesk
import SendbirdUIKit

class LoginViewController: UIViewController {

    @IBOutlet var userIdTextField: UITextField!
    @IBOutlet var accessTokenTextField: UITextField!
    @IBOutlet var nicknameTextField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()

        // On a small screen, the keyboard covers the login button. Return or a tap outside the fields hides it.
        [userIdTextField, accessTokenTextField, nicknameTextField].forEach { $0?.delegate = self }
        view.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard)))
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    @IBAction func login(_ sender: Any) {
        // user ID validation check
        guard let userId = userIdTextField.text?.collapsed else {
            userIdTextField.becomeFirstResponder()
            return
        }
        // nickname validation check
        guard let nickname = nicknameTextField.text?.collapsed else {
            nicknameTextField.becomeFirstResponder()
            return
        }
        
        // The sample passes the access token to the SDKs and does not store it. In production, get the token from
        // your own server, which issues it with the Platform API. Never put a Platform API token in the app.
        let token = accessTokenTextField.text?.collapsed
    
        SBUGlobals.currentUser = SBUUser(userId: userId, nickname: nickname)
        SBUGlobals.accessToken = token
        SendbirdUI.connect { user, error in
            guard let user = user, error == nil else {
                self.showLoginError(error)
                return
            }
            
            // MARK: Authenticate
            SBDSKMain.authenticate(withUserId: user.userId, accessToken: token) { error in
                guard error == nil else {
                    self.showLoginError(error)
                    return
                }
    
                self.accessTokenTextField.text = nil
                
                self.performSegue(withIdentifier: "authenticate", sender: nil)
            }
        }
    }
    
    private func showLoginError(_ error: Error?) {
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "Login failed", message: error?.localizedDescription, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }
    }
    
    @IBAction func unwindToLogin(segue: UIStoryboardSegue) { }
}

extension LoginViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
