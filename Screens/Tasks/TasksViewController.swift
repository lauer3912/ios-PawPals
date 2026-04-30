import UIKit
import SnapKit

class TasksViewController: UIViewController {
    private let dbService = DatabaseService.shared
    private var tasks: [CareTask] = []
    private let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tasks = dbService.loadTasks()
        tableView.reloadData()
    }

    private func setupUI() {
        view.backgroundColor = Theme.Colors.backgroundLight
        title = "Tasks"
        navigationController?.navigationBar.prefersLargeTitles = true

        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(TaskCell.self, forCellReuseIdentifier: "TaskCell")
        view.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalTo(view.safeAreaLayoutGuide) }
    }
}

extension TasksViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { tasks.count }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath) as! TaskCell
        cell.task = tasks[indexPath.row]
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 60 }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let task = tasks[indexPath.row]
        if !task.isCompleted {
            dbService.completeTask(id: task.id)
            tasks = dbService.loadTasks()
            tableView.reloadData()
        }
    }
}

class TaskCell: UITableViewCell {
    var task: CareTask? {
        didSet {
            titleLabel.text = task?.title
            categoryLabel.text = task?.category.rawValue
            iconView.image = UIImage(systemName: task?.category.icon ?? "checkmark")
            iconView.tintColor = task?.isCompleted == true ? Theme.Colors.success : Theme.Colors.secondary
        }
    }

    private let container = UIView()
    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let categoryLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
        setupUI()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setupUI() {
        container.backgroundColor = Theme.Colors.backgroundCard
        container.layer.cornerRadius = Theme.CornerRadius.medium
        contentView.addSubview(container)
        container.snp.makeConstraints { $0.edges.equalToSuperview().inset(UIEdgeInsets(top: 4, left: 16, bottom: 4, right: 16)) }

        iconView.contentMode = .scaleAspectFit
        container.addSubview(iconView)
        iconView.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(Theme.Spacing.md)
            make.centerY.equalToSuperview()
            make.size.equalTo(24)
        }

        titleLabel.font = Theme.Font.body()
        titleLabel.textColor = Theme.Colors.textPrimary
        container.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.leading.equalTo(iconView.snp.trailing).offset(Theme.Spacing.md)
            make.centerY.equalToSuperview()
        }
    }
}