//
//  ViewController.swift
//  Phone list
//
//  Created by Alua Kasymzhanova on 17.12.2025.
//

import UIKit




class ViewController: UIViewController {
    
    @IBOutlet weak var nameField: UITextField!
    
    @IBOutlet weak var surnameField: UITextField!
    
    @IBOutlet weak var phoneField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func addPerson(_ sender: Any) {
        
        let newPerson = Person(
               name: nameField.text ?? "",
               surname: surnameField.text ?? "",
               phone: phoneField.text ?? ""
           )

           var persons: [Person] = []

           if let data = UserDefaults.standard.data(forKey: personsKey) {
               persons = try! JSONDecoder().decode([Person].self, from: data)
           }

           persons.append(newPerson)

           let encoded = try! JSONEncoder().encode(persons)
           UserDefaults.standard.set(encoded, forKey: personsKey)

           nameField.text = ""
           surnameField.text = ""
           phoneField.text = ""
       }
    }
    


