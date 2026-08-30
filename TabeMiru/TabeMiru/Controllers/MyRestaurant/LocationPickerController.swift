//
//  LocationPickerController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 20/08/26.
//

import UIKit
import MapKit
import CoreLocation

final class LocationPickerController: BaseController {

    // MARK: - Completion

    var onLocationSelected: (
        (_ latitude: Double,
         _ longitude: Double,
         _ address: String) -> Void
    )?

    // MARK: - Initial Location

    private let initialLatitude: Double?
    private let initialLongitude: Double?
    private let initialAddress: String?

    // MARK: - Location Manager

    private let locationManager = CLLocationManager()
    private let geocoder = CLGeocoder()

    private var selectedCoordinate: CLLocationCoordinate2D?
    private var selectedAddress = ""

    private var selectedAnnotation: MKPointAnnotation?
    private var shouldShowCurrentLocation = false

    // MARK: - UI

    private let mapView = MKMapView()
    private let headerView = UIView()
    private let backButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    private let locationButton = UIButton(type: .system)

    private let bottomContainer = UIView()
    private let locationIconView = UIImageView()
    private let addressTitleLabel = UILabel()
    private let addressLabel = UILabel()
    private let confirmButton = UIButton(type: .system)

    private let activityIndicator = UIActivityIndicatorView(
        style: .medium
    )

    // MARK: - Init

    init(
        initialLatitude: Double? = nil,
        initialLongitude: Double? = nil,
        initialAddress: String? = nil
    ) {
        self.initialLatitude = initialLatitude
        self.initialLongitude = initialLongitude
        self.initialAddress = initialAddress

        super.init(
            nibName: nil,
            bundle: nil
        )
    }

    required init?(
        coder: NSCoder
    ) {
        fatalError(
            "init(coder:) has not been implemented"
        )
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setupLocationManager()

        mapView.delegate = self
        mapView.showsUserLocation = true
        mapView.userTrackingMode = .none

        setupMapGesture()
        configureInitialLocation()
    }

    override func viewWillAppear(
        _ animated: Bool
    ) {
        super.viewWillAppear(animated)

        navigationController?
            .setNavigationBarHidden(
                true,
                animated: false
            )

        tabBarController?.isTabBarHidden = true
    }

    override func viewWillDisappear(
        _ animated: Bool
    ) {
        super.viewWillDisappear(animated)

        navigationController?
            .setNavigationBarHidden(
                false,
                animated: false
            )

        tabBarController?.isTabBarHidden = false
    }

    // MARK: - Add Views

    override func addViews() {

        view.addSubview(mapView)
        view.addSubview(headerView)

        headerView.addSubview(backButton)
        headerView.addSubview(titleLabel)
        headerView.addSubview(locationButton)

        view.addSubview(bottomContainer)

        bottomContainer.addSubview(locationIconView)
        bottomContainer.addSubview(addressTitleLabel)
        bottomContainer.addSubview(addressLabel)
        bottomContainer.addSubview(confirmButton)
        bottomContainer.addSubview(activityIndicator)
    }

    // MARK: - Layout

    override func layoutViews() {

        mapView.translatesAutoresizingMaskIntoConstraints = false
        headerView.translatesAutoresizingMaskIntoConstraints = false
        backButton.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        locationButton.translatesAutoresizingMaskIntoConstraints = false
        bottomContainer.translatesAutoresizingMaskIntoConstraints = false
        locationIconView.translatesAutoresizingMaskIntoConstraints = false
        addressTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        addressLabel.translatesAutoresizingMaskIntoConstraints = false
        confirmButton.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            // MARK: Map

            mapView.topAnchor.constraint(
                equalTo: view.topAnchor
            ),

            mapView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),

            mapView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),

            mapView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),

            // MARK: Header

            headerView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),

            headerView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),

            headerView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),

            headerView.heightAnchor.constraint(
                equalToConstant: 58
            ),

            // MARK: Back Button

            backButton.leadingAnchor.constraint(
                equalTo: headerView.leadingAnchor,
                constant: 12
            ),

            backButton.centerYAnchor.constraint(
                equalTo: headerView.centerYAnchor
            ),

            backButton.widthAnchor.constraint(
                equalToConstant: 44
            ),

            backButton.heightAnchor.constraint(
                equalToConstant: 44
            ),

            // MARK: Title

            titleLabel.leadingAnchor.constraint(
                equalTo: backButton.trailingAnchor,
                constant: 4
            ),

            titleLabel.centerYAnchor.constraint(
                equalTo: headerView.centerYAnchor
            ),

            // MARK: Location Button

            locationButton.trailingAnchor.constraint(
                equalTo: headerView.trailingAnchor,
                constant: -12
            ),

            locationButton.centerYAnchor.constraint(
                equalTo: headerView.centerYAnchor
            ),

            locationButton.widthAnchor.constraint(
                equalToConstant: 44
            ),

            locationButton.heightAnchor.constraint(
                equalToConstant: 44
            ),

            // MARK: Bottom Container

            bottomContainer.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),

            bottomContainer.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),

            bottomContainer.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),

            bottomContainer.heightAnchor.constraint(
                equalToConstant: 190
            ),

            // MARK: Location Icon

            locationIconView.leadingAnchor.constraint(
                equalTo: bottomContainer.leadingAnchor,
                constant: 20
            ),

            locationIconView.topAnchor.constraint(
                equalTo: bottomContainer.topAnchor,
                constant: 20
            ),

            locationIconView.widthAnchor.constraint(
                equalToConstant: 36
            ),

            locationIconView.heightAnchor.constraint(
                equalToConstant: 36
            ),

            // MARK: Address Title

            addressTitleLabel.leadingAnchor.constraint(
                equalTo: locationIconView.trailingAnchor,
                constant: 12
            ),

            addressTitleLabel.trailingAnchor.constraint(
                equalTo: bottomContainer.trailingAnchor,
                constant: -20
            ),

            addressTitleLabel.topAnchor.constraint(
                equalTo: bottomContainer.topAnchor,
                constant: 18
            ),

            addressTitleLabel.heightAnchor.constraint(
                equalToConstant: 20
            ),

            // MARK: Address

            addressLabel.leadingAnchor.constraint(
                equalTo: locationIconView.trailingAnchor,
                constant: 12
            ),

            addressLabel.trailingAnchor.constraint(
                equalTo: bottomContainer.trailingAnchor,
                constant: -20
            ),

            addressLabel.topAnchor.constraint(
                equalTo: addressTitleLabel.bottomAnchor,
                constant: 2
            ),

            addressLabel.heightAnchor.constraint(
                equalToConstant: 42
            ),

            // MARK: Confirm Button

            confirmButton.leadingAnchor.constraint(
                equalTo: bottomContainer.leadingAnchor,
                constant: 20
            ),

            confirmButton.trailingAnchor.constraint(
                equalTo: bottomContainer.trailingAnchor,
                constant: -20
            ),

            confirmButton.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -16
            ),

            confirmButton.heightAnchor.constraint(
                equalToConstant: 52
            ),

            // MARK: Activity Indicator

            activityIndicator.centerXAnchor.constraint(
                equalTo: confirmButton.centerXAnchor
            ),

            activityIndicator.centerYAnchor.constraint(
                equalTo: confirmButton.centerYAnchor
            )
        ])
    }

    // MARK: - Configure

    override func configure() {

        super.configure()

        view.backgroundColor = UIColor(
            named: "background"
        )

        // MARK: Header

        headerView.backgroundColor = UIColor(
            named: "surface"
        )

        headerView.layer.cornerRadius = 18

        headerView.layer.maskedCorners = [
            .layerMinXMaxYCorner,
            .layerMaxXMaxYCorner
        ]

        headerView.layer.shadowColor =
            UIColor.black.cgColor

        headerView.layer.shadowOpacity = 0.08
        headerView.layer.shadowRadius = 8

        headerView.layer.shadowOffset = CGSize(
            width: 0,
            height: 3
        )

        // MARK: Back

        backButton.setImage(
            UIImage(
                systemName: "chevron.left"
            ),
            for: .normal
        )

        backButton.tintColor = UIColor(
            named: "primary"
        )

        // MARK: Title

        titleLabel.text =
            Resources.Strings.Location.selectLocation

        titleLabel.font =
            Resources.Fonts.Manrope.semiBold(
                size: 19
            )

        titleLabel.textColor = UIColor(
            named: "on-surface"
        )

        // MARK: Current Location

        locationButton.setImage(
            UIImage(
                systemName: "location.fill"
            ),
            for: .normal
        )

        locationButton.tintColor = UIColor(
            named: "primary"
        )

        // MARK: Bottom

        bottomContainer.backgroundColor =
            UIColor(named: "surface")

        bottomContainer.layer.cornerRadius = 24

        bottomContainer.layer.maskedCorners = [
            .layerMinXMinYCorner,
            .layerMaxXMinYCorner
        ]

        bottomContainer.layer.shadowColor =
            UIColor.black.cgColor

        bottomContainer.layer.shadowOpacity = 0.12
        bottomContainer.layer.shadowRadius = 12

        bottomContainer.layer.shadowOffset = CGSize(
            width: 0,
            height: -3
        )

        // MARK: Location Icon

        locationIconView.image =
            UIImage(
                systemName: "mappin.and.ellipse"
            )

        locationIconView.tintColor =
            UIColor(named: "primary")

        locationIconView.contentMode =
            .scaleAspectFit

        // MARK: Address Title

        addressTitleLabel.text =
            Resources.Strings.Location.selected

        addressTitleLabel.font =
            Resources.Fonts.Manrope.semiBold(
                size: 14
            )

        addressTitleLabel.textColor =
            UIColor(named: "on-surface")

        // MARK: Address

        addressLabel.text =
            Resources.Strings.Location.tapMap

        addressLabel.font =
            Resources.Fonts.Manrope.regular(
                size: 13
            )

        addressLabel.textColor =
            UIColor(named: "on-surface-variant")

        addressLabel.numberOfLines = 2

        // MARK: Confirm

        confirmButton.setTitle(
            Resources.Strings.Location.confirm,
            for: .normal
        )

        confirmButton.setTitleColor(
            .white,
            for: .normal
        )

        confirmButton.titleLabel?.font =
            Resources.Fonts.Manrope.semiBold(
                size: 16
            )

        confirmButton.backgroundColor =
            UIColor(named: "primary")

        confirmButton.layer.cornerRadius = 14

        confirmButton.isEnabled = false
        confirmButton.alpha = 0.5

        // MARK: Activity

        activityIndicator.hidesWhenStopped = true

        // MARK: Actions

        backButton.addTarget(
            self,
            action: #selector(backTapped),
            for: .touchUpInside
        )

        locationButton.addTarget(
            self,
            action: #selector(currentLocationTapped),
            for: .touchUpInside
        )

        confirmButton.addTarget(
            self,
            action: #selector(confirmTapped),
            for: .touchUpInside
        )
    }

    // MARK: - Location Manager

    private func setupLocationManager() {

        locationManager.delegate = self

        locationManager.desiredAccuracy =
            kCLLocationAccuracyBest

        checkLocationPermission()
    }

    private func checkLocationPermission() {

        switch locationManager.authorizationStatus {

        case .notDetermined:

            locationManager
                .requestWhenInUseAuthorization()

        case .authorizedWhenInUse,
             .authorizedAlways:

            locationManager.startUpdatingLocation()

        case .denied,
             .restricted:

            showLocationPermissionAlert()

        @unknown default:

            break
        }
    }

    // MARK: - Initial Location

    private func configureInitialLocation() {

        guard
            let latitude = initialLatitude,
            let longitude = initialLongitude
        else {
            return
        }

        let coordinate =
            CLLocationCoordinate2D(
                latitude: latitude,
                longitude: longitude
            )

        selectedCoordinate = coordinate

        selectedAddress = initialAddress ?? ""

        addressLabel.text =
            initialAddress?.isEmpty == false
            ? initialAddress
            : Resources.Strings.Location.findingAddress

        addSelectedAnnotation(
            coordinate: coordinate
        )

        let region =
            MKCoordinateRegion(
                center: coordinate,
                latitudinalMeters: 700,
                longitudinalMeters: 700
            )

        mapView.setRegion(
            region,
            animated: false
        )

        if selectedAddress.isEmpty {

            reverseGeocode(
                coordinate: coordinate,
                showLoading: false
            )

        } else {

            enableConfirmButton()
        }
    }

    private func showCurrentLocation(
        _ location: CLLocation
    ) {

        let coordinate = location.coordinate

        print(
            "📍 SHOW CURRENT LOCATION:",
            coordinate.latitude,
            coordinate.longitude
        )

        selectLocation(
            coordinate: coordinate
        )

        let region =
            MKCoordinateRegion(
                center: coordinate,
                latitudinalMeters: 500,
                longitudinalMeters: 500
            )

        mapView.setRegion(
            region,
            animated: true
        )
    }

    // MARK: - Map Gesture

    private func setupMapGesture() {

        let gesture =
            UITapGestureRecognizer(
                target: self,
                action: #selector(mapTapped)
            )

        gesture.numberOfTapsRequired = 1

        mapView.addGestureRecognizer(gesture)
    }

    // MARK: - Actions

    @objc
    private func backTapped() {

        navigationController?
            .popViewController(
                animated: true
            )
    }

    @objc
    private func currentLocationTapped() {

        switch locationManager.authorizationStatus {

        case .notDetermined:

            locationManager
                .requestWhenInUseAuthorization()

        case .authorizedWhenInUse,
             .authorizedAlways:

            shouldShowCurrentLocation = true

            locationManager.desiredAccuracy =
                kCLLocationAccuracyBest

            locationManager.startUpdatingLocation()

        case .denied,
             .restricted:

            showLocationPermissionAlert()

        @unknown default:

            break
        }
    }

    @objc
    private func mapTapped(
        _ gesture: UITapGestureRecognizer
    ) {

        let point =
            gesture.location(in: mapView)

        let coordinate =
            mapView.convert(
                point,
                toCoordinateFrom: mapView
            )

        selectLocation(
            coordinate: coordinate
        )
    }

    @objc
    private func confirmTapped() {

        guard let coordinate =
                selectedCoordinate
        else {
            return
        }

        guard !selectedAddress.isEmpty
        else {

            reverseGeocode(
                coordinate: coordinate,
                showLoading: true
            )

            return
        }

        confirmButton.isEnabled = false
        confirmButton.alpha = 0.6

        activityIndicator.startAnimating()

        onLocationSelected?(
            coordinate.latitude,
            coordinate.longitude,
            selectedAddress
        )

        navigationController?
            .popViewController(
                animated: true
            )
    }

    // MARK: - Select Location

    private func selectLocation(
        coordinate: CLLocationCoordinate2D
    ) {

        selectedCoordinate = coordinate
        selectedAddress = ""

        addressLabel.text =
            Resources.Strings.Location.findingAddress

        confirmButton.isEnabled = false
        confirmButton.alpha = 0.5

        addSelectedAnnotation(
            coordinate: coordinate
        )

        reverseGeocode(
            coordinate: coordinate,
            showLoading: false
        )
    }

    // MARK: - Annotation

    private func addSelectedAnnotation(
        coordinate: CLLocationCoordinate2D
    ) {

        if let selectedAnnotation {

            mapView.removeAnnotation(
                selectedAnnotation
            )
        }

        let annotation = MKPointAnnotation()

        annotation.coordinate = coordinate

        annotation.title =
            Resources.Strings.Location.selected

        selectedAnnotation = annotation

        mapView.addAnnotation(annotation)
    }

    // MARK: - Reverse Geocoding

    private func reverseGeocode(
        coordinate: CLLocationCoordinate2D,
        showLoading: Bool
    ) {

        if showLoading {
            activityIndicator.startAnimating()
        }

        let location =
            CLLocation(
                latitude: coordinate.latitude,
                longitude: coordinate.longitude
            )

        geocoder.cancelGeocode()

        geocoder.reverseGeocodeLocation(
            location
        ) { [weak self] placemarks, error in

            guard let self else {
                return
            }

            DispatchQueue.main.async {

                if showLoading {
                    self.activityIndicator.stopAnimating()
                }

                if let error {

                    print(
                        "❌ Reverse geocoding error:",
                        error
                    )

                    self.selectedAddress =
                        self.makeCoordinateAddress(
                            coordinate
                        )

                    self.addressLabel.text =
                        self.selectedAddress

                    self.enableConfirmButton()

                    return
                }

                guard let placemark =
                        placemarks?.first
                else {

                    self.selectedAddress =
                        self.makeCoordinateAddress(
                            coordinate
                        )

                    self.addressLabel.text =
                        self.selectedAddress

                    self.enableConfirmButton()

                    return
                }

                let address =
                    self.makeAddress(
                        from: placemark
                    )

                self.selectedAddress = address
                self.addressLabel.text = address

                self.enableConfirmButton()
            }
        }
    }

    // MARK: - Address

    private func makeAddress(
        from placemark: CLPlacemark
    ) -> String {

        var components: [String] = []

        if let name = placemark.name,
           !name.isEmpty {

            components.append(name)
        }

        if let street = placemark.thoroughfare,
           !street.isEmpty,
           street != placemark.name {

            components.append(street)
        }

        if let city = placemark.locality,
           !city.isEmpty {

            components.append(city)
        }

        if let country = placemark.country,
           !country.isEmpty {

            components.append(country)
        }

        if components.isEmpty {

            return makeCoordinateAddress(
                placemark.location?
                    .coordinate
                    ?? CLLocationCoordinate2D()
            )
        }

        return components.joined(
            separator: ", "
        )
    }

    private func makeCoordinateAddress(
        _ coordinate: CLLocationCoordinate2D
    ) -> String {

        String(
            format: "%.6f, %.6f",
            coordinate.latitude,
            coordinate.longitude
        )
    }

    // MARK: - Confirm State

    private func enableConfirmButton() {

        confirmButton.isEnabled = true
        confirmButton.alpha = 1
    }

    // MARK: - Permission Alert

    private func showLocationPermissionAlert() {

        let alert =
            UIAlertController(
                title: Resources.Strings.Location.access,
                message: Resources.Strings.Location.accessMessage,
                preferredStyle: .alert
            )

        alert.addAction(
            UIAlertAction(
                title: Resources.Strings.Location.cancel,
                style: .cancel
            )
        )

        alert.addAction(
            UIAlertAction(
                title: Resources.Strings.Location.openSettings,
                style: .default
            ) { _ in

                guard let url =
                        URL(
                            string:
                                UIApplication
                                .openSettingsURLString
                        )
                else {
                    return
                }

                UIApplication.shared.open(url)
            }
        )

        present(
            alert,
            animated: true
        )
    }
}

// MARK: - CLLocationManagerDelegate

extension LocationPickerController:
    CLLocationManagerDelegate {

    func locationManagerDidChangeAuthorization(
        _ manager: CLLocationManager
    ) {

        switch manager.authorizationStatus {

        case .authorizedWhenInUse,
             .authorizedAlways:

            manager.startUpdatingLocation()

        case .denied,
             .restricted:

            showLocationPermissionAlert()

        case .notDetermined:

            break

        @unknown default:

            break
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {

        guard let location = locations.last else {
            return
        }

        print(
            "📍 GPS:",
            location.coordinate.latitude,
            location.coordinate.longitude
        )

        // MARK: Current Location Button

        if shouldShowCurrentLocation {

            shouldShowCurrentLocation = false

            showCurrentLocation(location)

            manager.stopUpdatingLocation()

            return
        }

        // MARK: Initial Automatic Location

        if initialLatitude == nil &&
            initialLongitude == nil &&
            mapView.region.span.latitudeDelta > 20 {

            let coordinate =
                location.coordinate

            let region =
                MKCoordinateRegion(
                    center: coordinate,
                    latitudinalMeters: 1000,
                    longitudinalMeters: 1000
                )

            mapView.setRegion(
                region,
                animated: true
            )

            manager.stopUpdatingLocation()
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {

        print(
            "❌ Location error:",
            error
        )
    }
}

// MARK: - MKMapViewDelegate

extension LocationPickerController:
    MKMapViewDelegate {

    func mapView(
        _ mapView: MKMapView,
        viewFor annotation: MKAnnotation
    ) -> MKAnnotationView? {

        guard annotation is MKPointAnnotation
        else {
            return nil
        }

        let identifier = "SelectedLocation"

        var annotationView =
            mapView.dequeueReusableAnnotationView(
                withIdentifier: identifier
            ) as? MKMarkerAnnotationView

        if annotationView == nil {

            annotationView =
                MKMarkerAnnotationView(
                    annotation: annotation,
                    reuseIdentifier: identifier
                )

        } else {

            annotationView?.annotation = annotation
        }

        annotationView?.canShowCallout = true

        annotationView?.glyphImage =
            UIImage(
                systemName: "fork.knife"
            )

        annotationView?.markerTintColor =
            UIColor(
                named: "primary"
            )

        return annotationView
    }
}
