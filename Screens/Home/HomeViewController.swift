import UIKit
import SnapKit

class HomeViewController: UIViewController {
    private let dbService = DatabaseService.shared
    private var pets: [Pet] = []
    private var tasks: [CareTask] = []

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadData()
    }

    private func setupUI() {
        view.backgroundColor = Theme.Colors.backgroundLight
        title = "Home"
        navigationController?.navigationBar.prefersLargeTitles = true

        view.addSubview(scrollView)
        scrollView.snp.makeConstraints { $0.edges.equalTo(view.safeAreaLayoutGuide) }
        scrollView.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(view)
        }

        setupGreeting()
        setupPetsSection()
        setupTasksSection()
        setupQuickActions()
    }

    private func setupGreeting() {
        let greeting = UILabel()
        greeting.font = Theme.Font.largeTitle()
        greeting.textColor = Theme.Colors.textPrimary
        greeting.text = getGreeting()
        contentView.addSubview(greeting)
        greeting.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.lg)
            make.leading.equalToSuperview().offset(Theme.Spacing.lg)
        }
    }

    private func setupPetsSection() {
        let petsLabel = UILabel()
        petsLabel.text = "My Pets"
        petsLabel.font = Theme.Font.title3()
        petsLabel.textColor = Theme.Colors.textPrimary
        contentView.addSubview(petsLabel)
        petsLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.xl + 40)
            make.leading.equalToSuperview().offset(Theme.Spacing.lg)
        }

        let petsStack = UIStackView()
        petsStack.axis = .horizontal
        petsStack.spacing = Theme.Spacing.md
        contentView.addSubview(petsStack)
        petsStack.snp.makeConstraints { make in
            make.top.equalTo(petsLabel.snp.bottom).offset(Theme.Spacing.md)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.lg)
            make.height.equalTo(120)
        }

        for pet in pets.prefix(3) {
            let card = createPetCard(pet)
            petsStack.addArrangedSubview(card)
        }
    }

    private func createPetCard(_ pet: Pet) -> UIView {
        let card = UIView()
        card.backgroundColor = Theme.Colors.backgroundCard
        card.layer.cornerRadius = Theme.CornerRadius.large
        Theme.Shadow.apply(to: card)

        let iconView = UIImageView(image: UIImage(systemName: pet.species.icon))
        iconView.tintColor = Theme.Colors.primary
        iconView.contentMode = .scaleAspectFit
        card.addSubview(iconView)
        iconView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.md)
            make.centerX.equalToSuperview()
            make.size.equalTo(40)
        }

        let nameLabel = UILabel()
        nameLabel.text = pet.name
        nameLabel.font = Theme.Font.headline()
        nameLabel.textColor = Theme.Colors.textPrimary
        nameLabel.textAlignment = .center
        card.addSubview(nameLabel)
        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(iconView.snp.bottom).offset(Theme.Spacing.sm)
            make.centerX.equalToSuperview()
        }

        let breedLabel = UILabel()
        breedLabel.text = pet.breed
        breedLabel.font = Theme.Font.caption()
        breedLabel.textColor = Theme.Colors.textSecondary
        breedLabel.textAlignment = .center
        card.addSubview(breedLabel)
        breedLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(2)
            make.centerX.equalToSuperview()
        }

        card.snp.makeConstraints { make in
            make.width.equalTo(100)
        }
        return card
    }

    private func setupTasksSection() {
        let tasksLabel = UILabel()
        tasksLabel.text = "Today's Tasks"
        tasksLabel.font = Theme.Font.title3()
        tasksLabel.textColor = Theme.Colors.textPrimary
        contentView.addSubview(tasksLabel)
        tasksLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.xl + 180)
            make.leading.equalToSuperview().offset(Theme.Spacing.lg)
        }

        let tasksStack = UIStackView()
        tasksStack.axis = .vertical
        tasksStack.spacing = Theme.Spacing.sm
        contentView.addSubview(tasksStack)
        tasksStack.snp.makeConstraints { make in
            make.top.equalTo(tasksLabel.snp.bottom).offset(Theme.Spacing.md)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.lg)
        }

        for task in tasks.prefix(3) {
            let taskView = createTaskRow(task)
            tasksStack.addArrangedSubview(taskView)
        }
    }

    private func createTaskRow(_ task: CareTask) -> UIView {
        let row = UIView()
        row.backgroundColor = Theme.Colors.backgroundCard
        row.layer.cornerRadius = Theme.CornerRadius.medium

        let iconView = UIImageView(image: UIImage(systemName: task.category.icon))
        iconView.tintColor = Theme.Colors.secondary
        row.addSubview(iconView)
        iconView.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(Theme.Spacing.md)
            make.centerY.equalToSuperview()
            make.size.equalTo(24)
        }

        let titleLabel = UILabel()
        titleLabel.text = task.title
        titleLabel.font = Theme.Font.body()
        titleLabel.textColor = Theme.Colors.textPrimary
        row.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.leading.equalTo(iconView.snp.trailing).offset(Theme.Spacing.md)
            make.centerY.equalToSuperview()
        }

        row.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
        return row
    }

    private func setupQuickActions() {
        let actionsLabel = UILabel()
        actionsLabel.text = "Quick Actions"
        actionsLabel.font = Theme.Font.title3()
        actionsLabel.textColor = Theme.Colors.textPrimary
        contentView.addSubview(actionsLabel)
        actionsLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.xl + 300)
            make.leading.equalToSuperview().offset(Theme.Spacing.lg)
        }

        let actionsStack = UIStackView()
        actionsStack.axis = .horizontal
        actionsStack.spacing = Theme.Spacing.md
        actionsStack.distribution = .fillEqually
        contentView.addSubview(actionsStack)
        actionsStack.snp.makeConstraints { make in
            make.top.equalTo(actionsLabel.snp.bottom).offset(Theme.Spacing.md)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.lg)
            make.height.equalTo(80)
            make.bottom.equalToSuperview().offset(-Theme.Spacing.lg)
        }

        for (title, icon) in [("Log Walk", "figure.walk"), ("Log Meal", "fork.knife"), ("Add Pet", "plus"), ("Community", "person.2.fill")] {
            let btn = createActionButton(title: title, icon: icon)
            actionsStack.addArrangedSubview(btn)
        }
    }

    private func createActionButton(title: String, icon: String) -> UIButton {
        let button = UIButton(type: .system)
        button.backgroundColor = Theme.Colors.backgroundCard
        button.layer.cornerRadius = Theme.CornerRadius.medium

        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 4
        stack.isUserInteractionEnabled = false
        button.addSubview(stack)
        stack.snp.makeConstraints { make in make.center.equalToSuperview() }

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = Theme.Colors.primary
        iconView.contentMode = .scaleAspectFit
        iconView.snp.makeConstraints { make in make.size.equalTo(24) }
        stack.addArrangedSubview(iconView)

        let label = UILabel()
        label.text = title
        label.font = Theme.Font.caption()
        label.textColor = Theme.Colors.textSecondary
        stack.addArrangedSubview(label)

        return button
    }

    private func loadData() {
        dbService.createSampleDataIfNeeded()
        pets = dbService.loadPets()
        tasks = dbService.loadTasks()
    }

    private func getGreeting() -> String {
        let hour = Calendar.current.component(.hour, from: Date())
        if hour < 12 { return "Good Morning!" }
        if hour < 17 { return "Good Afternoon!" }
        return "Good Evening!"
    }
}