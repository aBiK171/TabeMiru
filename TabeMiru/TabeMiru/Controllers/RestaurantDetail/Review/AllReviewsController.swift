//
//  AllReviewsController.swift
//  TabeMiru
//

import UIKit

final class AllReviewsController: BaseController {
    
    // MARK: - Properties
    
    private let restaurant: Restaurant
    private let networkService = NetworkService()
    
    private var reviews: [Review] = []
    
    // MARK: - Views
    
    private let titleLabel = UILabel()
    private let closeButton = UIButton(type: .system)
    private let tableView = UITableView()
    private let emptyLabel = UILabel()
    private let activityIndicator = UIActivityIndicatorView(
        style: .medium
    )
    
    // MARK: - Init
    
    init(
        restaurant: Restaurant
    ) {
        
        self.restaurant = restaurant
        
        super.init(
            nibName: nil,
            bundle: nil
        )
        
        hidesBottomBarWhenPushed = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        fetchReviews()
    }
    
    override func viewWillAppear(
        _ animated: Bool
    ) {
        super.viewWillAppear(animated)
        
        navigationController?.setNavigationBarHidden(
            true,
            animated: false
        )
        
        tabBarController?.tabBar.isHidden = true
    }
    
    override func viewWillDisappear(
        _ animated: Bool
    ) {
        super.viewWillDisappear(animated)
        
        navigationController?.setNavigationBarHidden(
            false,
            animated: false
        )
        
        tabBarController?.tabBar.isHidden = false
    }
    
    // MARK: - Add Views
    
    override func addViews() {
        
        view.addSubview(titleLabel)
        view.addSubview(closeButton)
        view.addSubview(tableView)
        view.addSubview(emptyLabel)
        view.addSubview(activityIndicator)
    }
    
    // MARK: - Layout
    
    override func layoutViews() {
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        emptyLabel.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            // MARK: Title
            
            titleLabel.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 20
            ),
            
            titleLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),
            
            titleLabel.trailingAnchor.constraint(
                equalTo: closeButton.leadingAnchor,
                constant: -12
            ),
            
            // MARK: Close
            
            closeButton.centerYAnchor.constraint(
                equalTo: titleLabel.centerYAnchor
            ),
            
            closeButton.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            ),
            
            closeButton.widthAnchor.constraint(
                equalToConstant: 40
            ),
            
            closeButton.heightAnchor.constraint(
                equalToConstant: 40
            ),
            
            // MARK: Table
            
            tableView.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: 16
            ),
            
            tableView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            
            tableView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            
            tableView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),
            
            // MARK: Empty
            
            emptyLabel.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            
            emptyLabel.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            ),
            
            emptyLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 40
            ),
            
            emptyLabel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -40
            ),
            
            // MARK: Loading
            
            activityIndicator.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            
            activityIndicator.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            )
        ])
    }
    
    // MARK: - Configure
    
    override func configure() {
        
        super.configure()
        
        view.backgroundColor = UIColor(
            named: "bgColor"
        )
        
        // MARK: Title
        
        titleLabel.text = "All Reviews"
        
        titleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 26
            )
        
        titleLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        // MARK: Close
        
        closeButton.setImage(
            UIImage(
                systemName: "xmark"
            ),
            for: .normal
        )
        
        closeButton.tintColor = UIColor(
            named: "on-surface-variant"
        )
        
        closeButton.addTarget(
            self,
            action: #selector(closeTapped),
            for: .touchUpInside
        )
        
        // MARK: Table
        
        tableView.backgroundColor = UIColor(
            named: "bgColor"
        )
        
        tableView.separatorStyle = .none
        
        tableView.showsVerticalScrollIndicator = false
        
        tableView.register(
            ReviewCell.self,
            forCellReuseIdentifier: "ReviewCell"
        )
        
        tableView.dataSource = self
        
        tableView.delegate = self
        
        // MARK: Empty
        
        emptyLabel.text = "No reviews yet."
        
        emptyLabel.font =
            Resources.Fonts.Inter.regular(
                size: 16
            )
        
        emptyLabel.textColor = UIColor(
            named: "on-surface-variant"
        )
        
        emptyLabel.textAlignment = .center
        
        emptyLabel.isHidden = true
    }
}

// MARK: - Actions

private extension AllReviewsController {
    
    @objc
    func closeTapped() {
        
        self.navigationController?.popViewController(animated: true)
    }
}


// MARK: - Network

private extension AllReviewsController {
    
    func fetchReviews() {
        
        activityIndicator.startAnimating()
        emptyLabel.isHidden = true
        
        Task { [weak self] in
            
            guard let self else {
                return
            }
            
            do {
                
                let reviews =
                    try await networkService.fetchReviews(
                        restaurantID: restaurant.id
                    )
                
                await MainActor.run {
                    
                    self.reviews = reviews
                    
                    self.activityIndicator.stopAnimating()
                    
                    self.tableView.reloadData()
                    
                    self.emptyLabel.isHidden =
                        !reviews.isEmpty
                }
                
            } catch {
                
                print(
                    "❌ Failed to fetch reviews:",
                    error
                )
                
                await MainActor.run {
                    
                    self.activityIndicator.stopAnimating()
                    
                    self.emptyLabel.text =
                        "Unable to load reviews."
                    
                    self.emptyLabel.isHidden = false
                }
            }
        }
    }
}


// MARK: - UITableViewDataSource

extension AllReviewsController: UITableViewDataSource {
    
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        
        return reviews.count
    }
    
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        
        guard let cell =
                tableView.dequeueReusableCell(
                    withIdentifier: "ReviewCell",
                    for: indexPath
                ) as? ReviewCell
        else {
            return UITableViewCell()
        }
        
        let review = reviews[indexPath.row]
        
        cell.configure(
            with: review
        )
        
        return cell
    }
}


// MARK: - UITableViewDelegate

extension AllReviewsController: UITableViewDelegate {
    
    func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        
        return UITableView.automaticDimension
    }
    
    func tableView(
        _ tableView: UITableView,
        estimatedHeightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        
        return 130
    }
}
