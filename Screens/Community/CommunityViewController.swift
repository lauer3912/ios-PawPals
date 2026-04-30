import UIKit
import SnapKit

class CommunityViewController: UIViewController {
    private var posts: [CommunityPost] = []
    private let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        loadSamplePosts()
    }

    private func setupUI() {
        view.backgroundColor = Theme.Colors.backgroundLight
        title = "Community"
        navigationController?.navigationBar.prefersLargeTitles = true

        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(PostCell.self, forCellReuseIdentifier: "PostCell")
        view.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalTo(view.safeAreaLayoutGuide) }
    }

    private func loadSamplePosts() {
        posts = [
            CommunityPost(authorName: "Sarah", petName: "Buddy", petType: .dog, caption: "Buddy loved his morning walk today! 🌳", likes: 42, comments: 5),
            CommunityPost(authorName: "Mike", petName: "Whiskers", petType: .cat, caption: "Whiskers discovered the new cat tree 🐱", likes: 38, comments: 3),
            CommunityPost(authorName: "Emma", petName: "Coco", petType: .bird, caption: "Coco learned a new trick today! 🎉", likes: 56, comments: 8)
        ]
        tableView.reloadData()
    }
}

extension CommunityViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { posts.count }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PostCell", for: indexPath) as! PostCell
        cell.post = posts[indexPath.row]
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 280 }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) { tableView.deselectRow(at: indexPath, animated: true) }
}

class PostCell: UITableViewCell {
    var post: CommunityPost? {
        didSet {
            authorLabel.text = post?.authorName
            petLabel.text = post?.petName
            captionLabel.text = post?.caption
            likesLabel.text = "\(post?.likes ?? 0) likes"
            iconView.image = UIImage(systemName: post?.petType.icon ?? "pawprint.fill")
        }
    }

    private let container = UIView()
    private let headerView = UIView()
    private let iconView = UIImageView()
    private let authorLabel = UILabel()
    private let petLabel = UILabel()
    private let postImageContainer = UIView()
    private let captionLabel = UILabel()
    private let likesLabel = UILabel()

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

        headerView.backgroundColor = Theme.Colors.backgroundElevated
        headerView.layer.cornerRadius = Theme.CornerRadius.medium
        container.addSubview(headerView)
        headerView.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview().inset(Theme.Spacing.md)
            make.height.equalTo(50)
        }

        iconView.tintColor = Theme.Colors.primary
        iconView.contentMode = .scaleAspectFit
        headerView.addSubview(iconView)
        iconView.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(Theme.Spacing.md)
            make.centerY.equalToSuperview()
            make.size.equalTo(30)
        }

        authorLabel.font = Theme.Font.headline()
        authorLabel.textColor = Theme.Colors.textPrimary
        headerView.addSubview(authorLabel)
        authorLabel.snp.makeConstraints { make in
            make.leading.equalTo(iconView.snp.trailing).offset(Theme.Spacing.sm)
            make.top.equalToSuperview().offset(Theme.Spacing.sm)
        }

        petLabel.font = Theme.Font.caption()
        petLabel.textColor = Theme.Colors.textSecondary
        headerView.addSubview(petLabel)
        petLabel.snp.makeConstraints { make in
            make.leading.equalTo(authorLabel)
            make.bottom.equalToSuperview().offset(-Theme.Spacing.sm)
        }

        postImageContainer.backgroundColor = Theme.Colors.secondary.withAlphaComponent(0.2)
        postImageContainer.layer.cornerRadius = Theme.CornerRadius.medium
        container.addSubview(postImageContainer)
        postImageContainer.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom).offset(Theme.Spacing.md)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.md)
            make.height.equalTo(120)
        }

        captionLabel.font = Theme.Font.body()
        captionLabel.textColor = Theme.Colors.textPrimary
        captionLabel.numberOfLines = 2
        container.addSubview(captionLabel)
        captionLabel.snp.makeConstraints { make in
            make.top.equalTo(postImageContainer.snp.bottom).offset(Theme.Spacing.md)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.md)
        }

        likesLabel.font = Theme.Font.caption()
        likesLabel.textColor = Theme.Colors.textMuted
        container.addSubview(likesLabel)
        likesLabel.snp.makeConstraints { make in
            make.top.equalTo(captionLabel.snp.bottom).offset(Theme.Spacing.sm)
            make.leading.equalToSuperview().offset(Theme.Spacing.md)
            make.bottom.equalToSuperview().offset(-Theme.Spacing.md)
        }
    }
}