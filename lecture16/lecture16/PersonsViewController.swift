//
//  PersonsViewController.swift
//  lecture16
//
//  Created by naat minasiani on 22/05/2026.
//

import UIKit

enum Gender {
    case male
    case female
}

class Person {
    let name: String
    var age: Int
    var gender: Gender
    
    init(name: String, age: Int, gender: Gender) {
        self.name = name
        self.age = age
        self.gender = gender
    }
}

class PersonsVC: UIViewController {

    // MARK: UI
    
    let nameField = UITextField()
    let ageField = UITextField()
    let genderSegment = UISegmentedControl(items: ["Male", "Female"])
    let addButton = UIButton()
    let tableView = UITableView()
    
    var allPersons: [Person] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        view.backgroundColor = UIColor.systemPurple
        
        setupInputs()
        setupTableView()
    }
    
    func setupInputs() {
        let stack = UIStackView(arrangedSubviews: [nameField, ageField, genderSegment])
        stack.axis = .vertical
        stack.spacing = 10
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
        
        nameField.placeholder = "სახელი"
        nameField.backgroundColor = .white
        nameField.layer.cornerRadius = 8
        nameField.setLeftPadding(10)
        
        ageField.placeholder = "ასაკი"
        ageField.backgroundColor = .white
        ageField.layer.cornerRadius = 8
        ageField.keyboardType = .numberPad
        ageField.setLeftPadding(10)
        
        genderSegment.selectedSegmentIndex = 0
        
        // Button
        addButton.setTitle("დამატება", for: .normal)
        addButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(addButton)
        
        NSLayoutConstraint.activate([
            addButton.topAnchor.constraint(equalTo: stack.bottomAnchor, constant: 20),
            addButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        
        addButton.addTarget(self, action: #selector(addPerson), for: .touchUpInside)
    }
    
    func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        tableView.backgroundColor = .white
        tableView.layer.cornerRadius = 12
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: addButton.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -10)
        ])
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.dataSource = self
    }
    
    // MARK: Action
    
    @objc func addPerson() {
        guard let name = nameField.text, !name.isEmpty,
              let ageText = ageField.text, !ageText.isEmpty,
              let age = Int(ageText) else {
            showAlert()
            return
        }
        
        let gender: Gender = genderSegment.selectedSegmentIndex == 0 ? .male : .female
        
        let person = Person(name: name, age: age, gender: gender)
        allPersons.insert(person, at: 0)
        
        tableView.reloadData()
        
        nameField.text = ""
        ageField.text = ""
    }
    
    func showAlert() {
        let alert = UIAlertController(
            title: "შეცდომა",
            message: "გთხოვ შეავსე ყველა ველი",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

// MARK: TableView

extension PersonsVC: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        allPersons.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let person = allPersons[indexPath.row]
        
        cell.textLabel?.text = "\(person.name) - \(person.age)"
        return cell
    }
}

// MARK: Padding

extension UITextField {
    func setLeftPadding(_ amount: CGFloat) {
        let view = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: 40))
        leftView = view
        leftViewMode = .always
    }
}
