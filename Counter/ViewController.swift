//
//  ViewController.swift
//  Counter
//
//  Created by Moxa on 22/10/25.
//

import UIKit
import Foundation

class ViewController: UIViewController {
    @IBOutlet weak var Counter: UILabel!
    
    @IBOutlet weak var countButton: UIButton!
    
    @IBOutlet weak var plusButton: UIButton!
    
    @IBOutlet weak var minusButton: UIButton!
    
    @IBOutlet weak var refreshButton: UIButton!
    
    
    @IBOutlet weak var historyOfChanges: UITextView!
    
    
    private var countNum = 0
    let formatter = DateFormatter()

 
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        


    }
    
    func getCurrentDateTime() -> String {
            formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
            return formatter.string(from: Date())
        }
    
    
    @IBAction func addNumber(_ sender: Any) {
        
        countNum += 1
        
        Counter.text = "Значение счетчика: \(countNum)"

        historyOfChanges.text += "\n[\(getCurrentDateTime())] Значение изменено на +1"
        
    }
    
    @IBAction func plusNumber(_ sender: Any) {
        countNum += 1
        
        Counter.text = "Значение счетчика: \(countNum)"
        
        historyOfChanges.text += "\n[\(getCurrentDateTime())] Значение изменено на +1"
        
    }
    @IBAction func minusNumber(_ sender: Any) {
        if countNum > 0 {
        countNum -= 1
        Counter.text = "Значение счетчика: \(countNum)"
            historyOfChanges.text += "\n[\(getCurrentDateTime())] Значение изменено на -1"
            
            
        } else {
            historyOfChanges.text += "\n [\(getCurrentDateTime())] Попытка уменьшить значение счетчика ниже 0"
        }
        
        
        
    }
    
    @IBAction func refreshNumber(_ sender: Any) {
        countNum = 0
        Counter.text = "Значение счетчика: \(countNum)"
        historyOfChanges.text += "\n [\(getCurrentDateTime())] Значение сброшено"
    }
    
}

