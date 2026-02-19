//
//  MealPlanViewController.swift
//  DakotaGoodmanAssign2
//
//  Created by Goodman, Dakota K. on 2/15/26.
//

import UIKit

class MealPlanViewController: UIViewController {

            /*
             Calculation model (simple):
             • Baseline burn (BMR-ish): 1,800 kcal/day
             • Burn per step: 0.05 kcal
             • Burn per active minute: 8 kcal
             • totalBurn = 1800 + steps * 0.05 + minutes * 8
             • diffKcal = totalIntake - totalBurn
             • Pounds change: lbs = diffKcal / 3500 (display as positive number, 2 decimals)
             • Extra steps: use a while loop to subtract calories until balanced. Each step ≈ 0.05 kcal.
             Also convert steps to miles using 2000 steps ≈ 1 mile
             */
    
    @IBOutlet weak var MealsTextField: UITextField!
    @IBOutlet weak var SnacksTextField: UITextField!
    
    @IBOutlet weak var StepsTextField: UITextField!
    @IBOutlet weak var MinutesTextField: UITextField!
    
    @IBOutlet weak var SimulateLabel: UILabel! //Is eating or activity more
    @IBOutlet weak var SummaryLabel: UILabel! //How much weight is lost or gained
    @IBOutlet weak var StepsRemainLabel: UILabel! //Steps to balance if eating is more
    
    
    @IBAction func SimulateButton(sender: Any) {
        let mealsKCal = Double(MealsTextField.text ?? "0") ?? 0
        let snacksKCal = Double(SnacksTextField.text ?? "0") ?? 0
        let stepsToday = Double(StepsTextField.text ?? "0") ?? 0
        let minutesToday = Double(MinutesTextField.text ?? "0") ?? 0
        
        let totalIntake = mealsKCal + snacksKCal
        let totalBurn = 1800 + (stepsToday * 0.05) + (minutesToday * 8)
        let diffKCal = totalIntake - totalBurn
        let lbsChange = diffKCal / 3500
        
        if(diffKCal < 0){
            SimulateLabel.text = "Activity is more than Eating"
        }else if (diffKCal > 0){
            SimulateLabel.text = "Eating is more than Activity"
        }else{
            SimulateLabel.text = "Activity and Eating are Balanced"
        }
        
        if(lbsChange > 0){
            SummaryLabel.text = String(format: "You will gain %.2f pounds", lbsChange)
        }else if(lbsChange < 0){
            let convertedWeight = abs(lbsChange)
            SummaryLabel.text = String(format: "You will lose %.2f pounds", convertedWeight)
        }else{
            SummaryLabel.text = "Your weight won't change"
        }
        
        var balanceKCal: Double = diffKCal
        var balanceSteps: Double = 0
        while(balanceKCal > 0){
            balanceKCal -= 0.05
            balanceSteps += 1
        }
        let balanceMiles = balanceSteps / 2000
        StepsRemainLabel.text = String(format: "Steps needed to balance: %.0f (~%.1f miles)", balanceSteps, balanceMiles)
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        SimulateLabel.layer.cornerRadius = 12
        SimulateLabel.clipsToBounds = true
        SummaryLabel.layer.cornerRadius = 12
        SummaryLabel.clipsToBounds = true
        StepsRemainLabel.layer.cornerRadius = 12
        StepsRemainLabel.clipsToBounds = true
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
