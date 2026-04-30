import UIKit
import SnapKit

class ProfileViewController: UIViewController {
    private let dbService = DatabaseService.shared
    private var profile: UserProfile = UserProfile()

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        profile = dbService.loadUserProfile()
        updateUI()
    }

    private func setupUI() {
        view.backgroundColor = Theme.Colors.backgroundLight
        title = "Profile"
        navigationController?.navigationBar.prefersLargeTitles = true

        view.addSubview(scrollView)
        scrollView.snp.makeConstraints { $0.edges.equalTo(view.safeAreaLayoutGuide) }
        scrollView.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(view)
        }

        setupAvatar()
        setupStats()
        setupAchievements()
        setupSettings()
    }

    private func setupAvatar() {
        let avatarView = UIView()
        avatarView.backgroundColor = Theme.Colors.primary.withAlphaComponent(0.2)
        avatarView.layer.cornerRadius = 50
        contentView.addSubview(avatarView)
        avatarView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.lg)
            make.centerX.equalToSuperview()
            make.size.equalTo(100)
        }

        let avatarIcon = UIImageView(image: UIImage(systemName: "person.fill"))
        avatarIcon.tintColor = Theme.Colors.primary
        avatarIcon.contentMode = .scaleAspectFit
        avatarView.addSubview(avatarIcon)
        avatarIcon.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(50)
        }

        let nameLabel = UILabel()
        nameLabel.text = "Pet Parent"
        nameLabel.font = Theme.Font.title2()
        nameLabel.textColor = Theme.Colors.textPrimary
        nameLabel.tag = 100
        contentView.addSubview(nameLabel)
        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(avatarView.snp.bottom).offset(Theme.Spacing.md)
            make.centerX.equalToSuperview()
        }

        let levelBadge = UILabel()
        levelBadge.text = "Level 1"
        levelBadge.font = Theme.Font.caption()
        levelBadge.textColor = .white
        levelBadge.backgroundColor = Theme.Colors.primary
        levelBadge.layer.cornerRadius = 10
        levelBadge.clipsToBounds = true
        levelBadge.textAlignment = .center
        levelBadge.tag = 101
        contentView.addSubview(levelBadge)
        levelBadge.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(Theme.Spacing.sm)
            make.centerX.equalToSuperview()
            make.width.equalTo(80)
            make.height.equalTo(24)
        }
    }

    private func setupStats() {
        let statsLabel = UILabel()
        statsLabel.text = "Statistics"
        statsLabel.font = Theme.Font.title3()
        statsLabel.textColor = Theme.Colors.textPrimary
        contentView.addSubview(statsLabel)
        statsLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.xl + 180)
            make.leading.equalToSuperview().offset(Theme.Spacing.lg)
        }

        let statsStack = UIStackView()
        statsStack.axis = .horizontal
        statsStack.distribution = .fillEqually
        statsStack.spacing = Theme.Spacing.md
        contentView.addSubview(statsStack)
        statsStack.snp.makeConstraints { make in
            make.top.equalTo(statsLabel.snp.bottom).offset(Theme.Spacing.md)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.lg)
            make.height.equalTo(80)
        }

        for (title, value) in [("Tasks Done", "12"), ("Streak", "3 days"), ("Pets", "2")] {
            let statCard = createStatCard(title: title, value: value)
            statsStack.addArrangedSubview(statCard)
        }
    }

    private func createStatCard(title: String, value: String) -> UIView {
        let card = UIView()
        card.backgroundColor = Theme.Colors.backgroundCard
        card.layer.cornerRadius = Theme.CornerRadius.medium
        Theme.Shadow.apply(to: card, opacity: 0.08)

        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = Theme.Font.title2()
        valueLabel.textColor = Theme.Colors.primary
        valueLabel.tag = title == "Tasks Done" ? 200 : (title == "Streak" ? 201 : 202)
        card.addSubview(valueLabel)
        valueLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.md)
            make.centerX.equalToSuperview()
        }

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = Theme.Font.caption()
        titleLabel.textColor = Theme.Colors.textSecondary
        card.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(valueLabel.snp.bottom).offset(4)
            make.centerX.equalToSuperview()
        }

        return card
    }

    private func setupAchievements() {
        let achLabel = UILabel()
        achLabel.text = "Achievements"
        achLabel.font = Theme.Font.title3()
        achLabel.textColor = Theme.Colors.textPrimary
        contentView.addSubview(achLabel)
        achLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.xl + 280)
            make.leading.equalToSuperview().offset(Theme.Spacing.lg)
        }

        let achStack = UIStackView()
        achStack.axis = .horizontal
        achStack.distribution = .fillEqually
        contentView.addSubview(achStack)
        achStack.snp.makeConstraints { make in
            make.top.equalTo(achLabel.snp.bottom).offset(Theme.Spacing.md)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.lg)
            make.height.equalTo(70)
        }

        for (icon, title) in [("star.fill", "First Pet"), ("flame.fill", "7 Day Streak"), ("checkmark.seal.fill", "100 Tasks")] {
            let achCard = createAchCard(icon: icon, title: title)
            achStack.addArrangedSubview(achCard)
        }
    }

    private func createAchCard(icon: String, title: String) -> UIView {
        let card = UIView()
        card.backgroundColor = Theme.Colors.backgroundCard
        card.layer.cornerRadius = Theme.CornerRadius.medium

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = Theme.Colors.accent
        card.addSubview(iconView)
        iconView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.md)
            make.centerX.equalToSuperview()
            make.size.equalTo(24)
        }

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = Theme.Font.caption()
        titleLabel.textColor = Theme.Colors.textSecondary
        titleLabel.numberOfLines = 2
        titleLabel.textAlignment = .center
        card.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(iconView.snp.bottom).offset(4)
            make.leading.trailing.equalToSuperview().inset(4)
        }

        return card
    }

    private func setupSettings() {
        let settingsLabel = UILabel()
        settingsLabel.text = "Settings"
        settingsLabel.font = Theme.Font.title3()
        settingsLabel.textColor = Theme.Colors.textPrimary
        contentView.addSubview(settingsLabel)
        settingsLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(Theme.Spacing.xl + 370)
            make.leading.equalToSuperview().offset(Theme.Spacing.lg)
        }

        let settingsStack = UIStackView()
        settingsStack.axis = .vertical
        settingsStack.spacing = Theme.Spacing.sm
        contentView.addSubview(settingsStack)
        settingsStack.snp.makeConstraints { make in
            make.top.equalTo(settingsLabel.snp.bottom).offset(Theme.Spacing.md)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.lg)
            make.bottom.equalToSuperview().offset(-Theme.Spacing.lg)
        }

        for setting in ["Notifications", "Privacy", "Help & Support", "About"] {
            let row = createSettingRow(title: setting)
            settingsStack.addArrangedSubview(row)
        }
    }

    private func createSettingRow(title: String) -> UIView {
        let row = UIView()
        row.backgroundColor = Theme.Colors.backgroundCard
        row.layer.cornerRadius = Theme.CornerRadius.medium

        let label = UILabel()
        label.text = title
        label.font = Theme.Font.body()
        label.textColor = Theme.Colors.textPrimary
        row.addSubview(label)
        label.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(Theme.Spacing.md)
            make.centerY.equalToSuperview()
        }

        let chevron = UIImageView(image: UIImage(systemName: "chevron.right"))
        chevron.tintColor = Theme.Colors.textMuted
        row.addSubview(chevron)
        chevron.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-Theme.Spacing.md)
            make.centerY.equalToSuperview()
            make.size.equalTo(16)
        }

        row.snp.makeConstraints { make in make.height.equalTo(50) }
        return row
    }

    private func updateUI() {
        if let levelLabel = contentView.viewWithTag(101) as? UILabel {
            levelLabel.text = "Level \(profile.level)"
        }
    }
}