//
//  ViewController.swift
//  DakotaGoodmanAssign2
//
//  Created by Goodman, Dakota K. on 2/13/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var backgroundImageView: UIImageView!
  
    
    @IBOutlet weak var CaloriesStackView: UIStackView!
    
    @IBOutlet weak var StepsStackView: UIStackView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
            backgroundImageView.alpha = 0.5
            backgroundImageView.layer.cornerRadius = 12
            backgroundImageView.clipsToBounds = true
        CaloriesStackView.layer.cornerRadius = 12
        CaloriesStackView.clipsToBounds = true
        
        StepsStackView.layer.cornerRadius = 12
        StepsStackView.clipsToBounds = true

        // Do any additional setup after loading the view.
    }


}

