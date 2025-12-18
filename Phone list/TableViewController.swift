//
//  TableViewController.swift
//  Phone list
//
//  Created by Alua Kasymzhanova on 17.12.2025.
//

import UIKit

class TableViewController: UITableViewController {
    var persons: [Person] = []

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadPersons()
    }

    func loadPersons() {
        if let data = UserDefaults.standard.data(forKey: personsKey) {
            do {
                persons = try JSONDecoder().decode([Person].self, from: data)
            } catch {
                print("Ошибка загрузки")
            }
        }
        tableView.reloadData()
    }

    

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return persons.count
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell")
            ?? UITableViewCell(style: .subtitle, reuseIdentifier: "Cell")

        let person = persons[indexPath.row]
        cell.textLabel?.text = "\(person.name) \(person.surname)"
        cell.detailTextLabel?.text = person.phone

        return cell
    }

    

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "editPersonSegue", sender: indexPath)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "editPersonSegue",
           let indexPath = sender as? IndexPath,
           let vc = segue.destination as? PersonEditViewController {

            vc.person = persons[indexPath.row]
            vc.personIndex = indexPath.row
        }
    }

    

    override func tableView(_ tableView: UITableView,
                            commit editingStyle: UITableViewCell.EditingStyle,
                            forRowAt indexPath: IndexPath) {

        if editingStyle == .delete {
            persons.remove(at: indexPath.row)
            UserDefaults.standard.set(try? JSONEncoder().encode(persons), forKey: personsKey)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
}
