import UIKit
import SnapKit

class CatsViewController: UIViewController {
    private let dbService = DatabaseService.shared
    private var pets: [Pet] = []
    private let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        pets = dbService.loadPets()
        tableView.reloadData()
    }

    private func setupUI() {
        view.backgroundColor = Theme.Colors.backgroundLight
        title = "My Pets"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addPetTapped))
        navigationItem.rightBarButtonItem?.tintColor = Theme.Colors.primary

        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(PetCell.self, forCellReuseIdentifier: "PetCell")
        view.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalTo(view.safeAreaLayoutGuide) }
    }

    @objc private func addPetTapped() {
        let alert = UIAlertController(title: "Add New Pet", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "Pet Name" }
        alert.addTextField { $0.placeholder = "Breed" }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Add", style: .default) { [weak self] _ in
            guard let name = alert.textFields?[0].text, !name.isEmpty, let breed = alert.textFields?[1].text, !breed.isEmpty else { return }
            let pet = Pet(name: name, species: .dog, breed: breed, birthDate: Date())
            self?.dbService.addPet(pet)
            self?.pets = self?.dbService.loadPets() ?? []
            self?.tableView.reloadData()
        })
        present(alert, animated: true)
    }
}

extension CatsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { pets.count }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PetCell", for: indexPath) as! PetCell
        cell.pet = pets[indexPath.row]
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 90 }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) { tableView.deselectRow(at: indexPath, animated: true) }
}

class PetCell: UITableViewCell {
    var pet: Pet? {
        didSet {
            nameLabel.text = pet?.name
            breedLabel.text = pet?.breed
            healthLabel.text = "Health: \(pet?.healthScore ?? 0)/100"
            iconView.image = UIImage(systemName: pet?.species.icon ?? "pawprint.fill")
        }
    }

    private let container = UIView()
    private let iconView = UIImageView()
    private let nameLabel = UILabel()
    private let breedLabel = UILabel()
    private let healthLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
        setupUI()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setupUI() {
        container.backgroundColor = Theme.Colors.backgroundCard
        container.layer.cornerRadius = Theme.CornerRadius.large
        contentView.addSubview(container)
        container.snp.makeConstraints { $0.edges.equalToSuperview().inset(UIEdgeInsets(top: 4, left: 16, bottom: 4, right: 16)) }

        iconView.tintColor = Theme.Colors.primary
        iconView.contentMode = .scaleAspectFit
        container.addSubview(iconView)
        iconView.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(Theme.Spacing.md)
            make.centerY.equalToSuperview()
            make.size.equalTo(40)
        }

        nameLabel.font = Theme.Font.headline()
        nameLabel.textColor = Theme.Colors.textPrimary
        container.addSubview(nameLabel)
        nameLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.lg)
            make.leading.equalTo(iconView.snp.trailing).offset(Theme.Spacing.md)
        }

        breedLabel.font = Theme.Font.subhead()
        breedLabel.textColor = Theme.Colors.textSecondary
        container.addSubview(breedLabel)
        breedLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(4)
            make.leading.equalTo(nameLabel)
        }

        healthLabel.font = Theme.Font.caption()
        healthLabel.textColor = Theme.Colors.success
        container.addSubview(healthLabel)
        healthLabel.snp.makeConstraints { make in
            make.top.equalTo(breedLabel.snp.bottom).offset(4)
            make.leading.equalTo(nameLabel)
        }
    }
}