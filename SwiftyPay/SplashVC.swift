//
//  SplashVC.swift
//  SwiftyPay
//
//  Created by Jivesh Soni on 17/11/26.
//

import UIKit

class SplashVC: UIViewController {

    // MARK: - Storyboard Outlets
    @IBOutlet weak var livePill: UIView!
    @IBOutlet weak var langPill: UIView!
    @IBOutlet weak var heroCard: UIView!
    @IBOutlet weak var logoBox: UIView!
    @IBOutlet weak var proBadge: UILabel!
    @IBOutlet weak var f1Card: UIView!
    @IBOutlet weak var f2Card: UIView!
    @IBOutlet weak var f3Card: UIView!
    @IBOutlet weak var securityCard: UIView!
    @IBOutlet weak var getStartedButton: UIButton!
    @IBOutlet weak var faceIdButton: UIButton!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        applyStyling()
    }

    // MARK: - Runtime Styling
    private func applyStyling() {
        // Pills
        [livePill, langPill].forEach { pill in
            pill?.layer.cornerRadius = 17
            pill?.layer.borderWidth = 1
            pill?.layer.borderColor = UIColor(red: 0.90, green: 0.93, blue: 0.97, alpha: 1.0).cgColor
        }

        // Hero Card
        heroCard?.layer.cornerRadius = 28
        heroCard?.layer.shadowColor = UIColor.black.cgColor
        heroCard?.layer.shadowOpacity = 0.06
        heroCard?.layer.shadowOffset = CGSize(width: 0, height: 6)
        heroCard?.layer.shadowRadius = 18

        // Logo Box
        logoBox?.layer.cornerRadius = 20
        logoBox?.layer.borderWidth = 1
        logoBox?.layer.borderColor = UIColor(red: 0.88, green: 0.92, blue: 0.98, alpha: 1.0).cgColor

        // Pro Badge
        proBadge?.layer.cornerRadius = 6
        proBadge?.layer.masksToBounds = true

        // Feature Cards
        [f1Card, f2Card, f3Card].forEach { card in
            card?.layer.cornerRadius = 14
        }

        // Security Banner
        securityCard?.layer.cornerRadius = 18
        securityCard?.layer.borderWidth = 1
        securityCard?.layer.borderColor = UIColor(red: 0.88, green: 0.92, blue: 0.98, alpha: 1.0).cgColor

        // Action Buttons
        getStartedButton?.layer.cornerRadius = 16
        getStartedButton?.layer.shadowColor = UIColor(red: 0.04, green: 0.42, blue: 1.0, alpha: 1.0).cgColor
        getStartedButton?.layer.shadowOpacity = 0.35
        getStartedButton?.layer.shadowOffset = CGSize(width: 0, height: 6)
        getStartedButton?.layer.shadowRadius = 10

        faceIdButton?.layer.cornerRadius = 16
        faceIdButton?.layer.borderWidth = 1
        faceIdButton?.layer.borderColor = UIColor(white: 0.88, alpha: 1.0).cgColor
    }

    // MARK: - Storyboard Actions
    @IBAction func getStartedTapped(_ sender: UIButton) {
        print("Get Started tapped")
    }

    @IBAction func faceIdTapped(_ sender: UIButton) {
        print("Face ID tapped")
    }

    @IBAction func signInTapped(_ sender: UIButton) {
        print("Sign In tapped")
    }
}
