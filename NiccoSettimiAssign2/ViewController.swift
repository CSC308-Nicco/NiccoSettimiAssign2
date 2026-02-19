//
//  ViewController.swift
//  NiccoSettimiAssign2
//
//  Created by Settimi, Niccolo B. on 2/18/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var mealInput: UITextField!
    @IBOutlet weak var snackInput: UITextField!
    
    @IBOutlet weak var stepsInput: UITextField!
    @IBOutlet weak var minutesInput: UITextField!
    
    @IBOutlet weak var eatingOutput: UILabel!
    @IBOutlet weak var resultsOutput: UILabel!
    @IBOutlet weak var stepsOutput: UILabel!
    
    @IBAction func donePressed(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }
    
    @IBAction func simulatePressed(_ sender: UIButton) {
        
        let mealVal: Double = Double(mealInput.text ?? "0") ?? 0
        let snackVal: Double = Double(snackInput.text ?? "0") ?? 0
        let stepsVal: Double = Double(stepsInput.text ?? "0") ?? 0
        let minutesVal: Double = Double(minutesInput.text ?? "0") ?? 0
        
        let foodCalories = mealVal + snackVal
        
        let caloriesBurned: Double = 1800 + (stepsVal * 0.05) + (minutesVal * 8)
        
        var diff = foodCalories - caloriesBurned
        
        let pounds = diff / 3500
    
        eatingOutput.text = "Eating is \(diff > 0 ? "more" : "less") than activity."
        
        resultsOutput.text = "You will \(pounds > 0 ? "gain" : "lose") \(String(format: "%.2f", abs(pounds))) lbs today."
        
        var remainingSteps: Double = 0
        
        while (diff > 0)
        {
            remainingSteps += 1
            diff -= 0.05
        }
        
        let miles: Double = remainingSteps / 2000
        
        stepsOutput.text = "Steps to balance: \(Int(remainingSteps)) (~\(String(format: "%.2f", miles)) miles)"
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

